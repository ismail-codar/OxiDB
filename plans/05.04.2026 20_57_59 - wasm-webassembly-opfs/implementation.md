# Implementation: WebAssembly Support + OPFS Backend

## Mimarî Özeti

OxiDB'nin mevcut yapısı WASM desteği için uygun:
- **`OxiDb::open_in_memory()`** zaten mevcut, tüm veri RAM'de kalıyor
- **`StorageBackend` / `WalBackend`** enum'ları abstract — `InMemStorage` zaten çalışıyor
- **`ChangeStreamBroker`** — `mpsc::sync_channel` kullanıyor, WASM'de `crossbeam` veya vec-queue ile replace edilebilir
- **`btree_collection.rs`** — `parking_lot` WASM'de çalışır (wasm-bind 0.2.90+)

**İlk yaklaşım**: `open_in_memory()` ile başla — WASM binary'si compile edilsin, CRUD + change stream çalışsın.

**Sonraki**: JS tarafında OPFS'e periyodik snapshot al (serialize/deserialize).

## Faz 1: WASM Derleme + RAM Üzerinde CRUD

### 1. Adım: Cargo Workspace + `oxidb-wasm` Crate

**Yapılacak:**
- `oxidb-wasm/Cargo.toml` oluştur
- Root `Cargo.toml`'da `members`'a `oxidb-wasm` ekle

**İlgili dosyalar:**
- `Cargo.toml` (root)
- `oxidb-wasm/Cargo.toml` (yeni)

**Efor:** Düşük (30 dk)

---

### 2. Adım: Core Kütüphaneyi WASM Uyumlu Hale Getirme

**Yapılacak:**

`src/storage.rs` — `memmap2`, `zstd`, `thread_local!` WASM'de yok:

```rust
#[cfg(not(target_arch = "wasm32"))]
use memmap2::Mmap;

#[cfg(not(target_arch = "wasm32"))]
thread_local! { static ZSTD_COMPRESSOR: ... }
```

WASM'de storage okumaya gerek yok zaten (in-memory mode kullanılır).

`src/wal.rs` — `zstd` thread_local:

```rust
#[cfg(not(target_arch = "wasm32"))]
thread_local! { static ZSTD_COMPRESSOR: ... }
```

`src/fts.rs` — `mpsc::sync_channel` + `std::thread::spawn`:

```rust
#[cfg(not(target_arch = "wasm32"))]
pub struct FtsIndex { ... thread channel ... }

#[cfg(target_arch = "wasm32")]
pub struct FtsIndex { ... no-op ... }
```

`src/engine.rs` — `std::thread::spawn` (TTL thread, FTS thread, scheduler thread):

```rust
#[cfg(not(target_arch = "wasm32"))]
pub fn start_ttl_thread(...) { std::thread::Builder::new()... }

#[cfg(target_arch = "wasm32")]
pub fn start_ttl_thread(...) { /* no-op: WASM'de thread yok */ }
```

`src/btree_collection.rs` — `rayon` kullanımı:

```rust
#[cfg(not(target_arch = "wasm32"))]
use rayon::prelude::*;

#[cfg(target_arch = "wasm32")]
// Tek thread — sequential fallback kullan
```

`src/blob.rs` — `std::thread::spawn` kullanıyor. WASM'de no-op.

`src/crypto.rs` — `rand` + `aes-gcm` WASM'de çalışmalı (test lazım).

**İlgili dosyalar:**
- `src/storage.rs`
- `src/wal.rs`
- `src/fts.rs`
- `src/engine.rs`
- `src/btree_collection.rs`
- `src/blob.rs`
- `src/btree/wal.rs`
- `src/mmap_index.rs` (tümü WASM'de hariç tut)
- `src/mmap_field_index.rs` (tümü WASM'de hariç tut)

**Efor:** Yüksek (4 saat)

---

### 3. Adım: `mpsc` → WASM-Safe Channel

**Yapılacak:**
- `src/change_stream.rs` — `std::sync::mpsc` WASM'de çalışır (thread yok ama kanal var)
- Ancak WASM'de receiver tarafı bloklayamaz → `try_recv()` tabanlı polling
- Veya `crossbeam-channel` → `wasm` compatible

**Karar:** `std::sync::mpsc` zaten `wasm32-unknown-unknown`'da çalışır. Change stream `try_recv()` tabanlı polling'e döndürülür (JS `setInterval` ile).

**Efor:** Düşük (1 saat)

---

### 4. Adım: `oxidb-wasm` Crate Oluşturma

**Yapılacak:**
- `oxidb-wasm/Cargo.toml`:

```toml
[package]
name = "oxidb-wasm"
version = "0.1.0"
edition = "2024"

[lib]
crate-type = ["cdylib", "rlib"]

[dependencies]
oxidb = { path = ".." }
wasm-bindgen = "0.2"
wasm-bindgen-futures = "0.4"
js-sys = "0.3"
serde-wasm-bindgen = "0.6"
gloo-timers = "0.3"
send_wrapper = "0.6"
serde_json = "1"
console_error_panic_hook = "0.1"
```

- `oxidb-wasm/src/lib.rs` — giriş noktası, `OxiDbWasm` struct
- `oxidb-wasm/src/api.rs` — `#[wasm_bindgen]` fonksiyonlar:

```rust
#[wasm_bindgen]
pub struct OxiDbWasm {
    db: Arc<OxiDb>,
    broker: ChangeStreamBroker,
}

#[wasm_bindgen]
impl OxiDbWasm {
    #[wasm_bindgen(constructor)]
    pub fn new() -> OxiDbWasm { ... OxiDb::open_in_memory() ... }

    pub fn insert(&self, collection: &str, doc_json: &str) -> Result<String, JsError> { ... }
    pub fn insert_many(&self, collection: &str, docs_json: &str) -> Result<String, JsError> { ... }
    pub fn find(&self, collection: &str, query_json: &str, options_json: &str) -> Result<String, J> { ... }
    pub fn count(&self, collection: &str, query_json: &str) -> Result<String, JsError> { ... }
    pub fn update_one(&self, collection: &str, query_json: &str, update_json: &str) -> Result<String, JsError> { ... }
    pub fn update_many(&self, ...) -> ...
    pub fn delete_one(&self, ...) -> ...
    pub fn delete_many(&self, ...) -> ...
    pub fn sql(&self, sql_text: &str) -> Result<String, JsError> { ... }

    pub fn change_stream(&self) -> ChangeStreamJs { ... }

    // Snapshot export/import (JS tarafı OPFS'e kaydeder)
    pub fn snapshot(&self) -> Result<JsValue, JsError> { ... }
    pub fn restore(&mut self, snapshot: JsValue) -> Result<(), JsError> { ... }
}

#[wasm_bindgen]
pub struct ChangeStreamJs {
    db: Arc<OxiDb>,
    last_token: u64,
}

#[wasm_bindgen]
impl ChangeStreamJs {
    pub fn next(&mut self) -> Option<String> { ... }    // polling tabanlı
}
```

**İlgili dosyalar:**
- `oxidb-wasm/Cargo.toml` (yeni)
- `oxidb-wasm/src/lib.rs` (yeni)
- `oxidb-wasm/src/api.rs` (yeni)

**Efor:** Orta (3 saat)

**Bağımlılıklar:** Adım 2-3 tamamlanmalı

---

### 5. Adım: Build + wasm-pack

**Yapılacak:**
- `wasm-pack` kurulum notları
- `wasm-pack build --target web --release`
- Binary boyut kontrolü (< 3 MB)
- `.wasm-opt` optimizasyonu

**Efor:** Düşük (1 saat)

**Bağımlılıklar:** Adım 4 tamamlanmalı

---

### 6. Adım: JavaScript API + npm Paketi

**Yapılacak:**
- `oxidb-wasm/pkg/` — wasm-pack otomatik oluşturur
- `oxidb-wasm/src/js/OxiDb.ts` — TypeScript wrapper:

```typescript
import init, { OxiDbWasm, ChangeStreamJs } from "./pkg/oxidb_wasm.js";

export class OxiDb {
  private wasm: OxiDbWasm;

  static async create(): Promise<OxiDb> {
    await init();
    return new OxiDb(new OxiDbWasm());
  }

  async insert(collection: string, doc: object): Promise<DocumentId> { ... }
  async find(collection: string, query?: object, options?: FindOptions): Promise<Document[]> { ... }
  async updateOne(collection: string, query: object, update: object): Promise< number> { ... }
  async deleteOne(collection: string, query: object): Promise<number> { ... }
  async sql(sqlText: string): Promise<SqlResult> { ... }

  watch(collection?: string): ChangeStream { ... }

  // OPFS Persistence (Faz 2)
  async persistToOpfs(directory?: string): Promise<void> { ... }
  async restoreFromOpfs(directory?: string): Promise<void> { ... }
}
```

- `package.json` — npm paketi tanımı
- TypeScript type definitions

**İlgili dosyalar:**
- `oxidb-wasm/src/js/OxiDb.ts` (yeni)
- `oxidb-wasm/package.json` (yeni)

**Efor:** Orta (3 saat)

**Bağımlılıklar:** Adım 5 tamamlanmalı

---

## Faz 2: OPFS Persistence (Snapshot-Based)

### 7. Adım: Snapshot Export/Import

**Yapılacak:**
- Rust tarafında `OxiDb::snapshot()` — tüm koleksiyonları `HashMap<collection_name, Vec<(doc_id, doc_json)>>` olarak serialize et
- JavaScript tarafında bu snapshot'ı OPFS'e kaydet:

```typescript
async persistToOpfs() {
  const snapshotJson = this.wasm.exportSnapshot();
  const buffer = new TextEncoder().encode(snapshotJson);

  const dirHandle = await navigator.storage.getDirectory();
  const fileHandle = await dirHandle.getFileHandle('oxidb.snapshot', { create: true });
  const writable = await fileHandle.createWritable();
  await writable.write(buffer);
  await writable.close();
}
```

- `OxiDb::restoreSnapshot(json)` — snapshot'tan tüm koleksiyonları yeniden yükle

**İlgili dosyalar:**
- `oxidb-wasm/src/api.rs` — `exportSnapshot()`, `restoreSnapshot()`
- `oxidb-wasm/src/js/OxiDb.ts` — `persistToOpfs()`, `restoreFromOpfs()`
- `src/engine.rs` — `iter_collection()` public metod ekle

**Efor:** Orta (3 saat)

**Bağımlılıklar:** Adım 6 tamamlanmalı

---

### 8. Adım: Auto-Persist (Periyodik OPFS Kayıt)

**Yapılacak:**
- JavaScript `setInterval` ile periyodik snapshot:

```typescript
startAutoPersist(intervalMs: number = 5000) {
  this.persistTimer = setInterval(() => {
    this.persistToOpfs();
  }, intervalMs);
}
```

— Veya Rust tarafında `gloo-timers` ile:

```rust
pub fn schedule_auto_persist(&self, interval_ms: u32) {
    let db = Arc::clone(&self.db);
    Interval::new(interval_ms, move || {
        let snapshot = export_snapshot(&db);
        // JS'e callback ile gönder
    }).forget();
}
```

**Efor:** Düşük (1 saat)

**Bağımlılıklar:** Adım 7 tamamlanmalı

---

### 9. Adım: Sync Framework Arayüzü (PowerSync / Electric SQL)

**Yapılacak:**
- Change stream eventi PowerSync/Electric SQL formatına dönüştür:

```typescript
interface ChangeEvent {
  op: 'insert' | 'update' | 'delete';
  collection: string;
  doc_id: string;
  data?: object;       // insert: full doc, update: patch, delete: undefined
  timestamp: number;   // epoch ms
  token: number;       // resume token
  tx_id?: number;
}
```

- `SyncConnector` interface:

```typescript
interface SyncConnector {
  // Apply remote changes (from PowerSync/Electric SQL)
  applyChanges(changes: ChangeEvent[]): void;

  // Get local changes to send to server
  getChanges(sinceToken: number): ChangeEvent[];

  // Resume from last known token
  getLastToken(): number;
}
```

- TypeScript implementation of `SyncConnector` using OxiDB's change stream

**İlgili dosyalar:**
- `oxidb-wasm/src/js/SyncConnector.ts` (new)
- `oxidb-wasm/src/change_stream_js.rs` — event format conversion

**Efor:** Orta (3 saat)

**Bağımlılıklar:** Adım 7-8 completed

---

## Faz 3: OPFS Native Storage (Future)

### 10. Adım: `StorageBackend::Opfs` (Optional, Future)

**Yapılacak:**
Add `Opfs(OpfsStorage)` variant to `StorageBackend` enum.
- Uses `web_sys` to call OPFS APIs via `JsFuture`
- Same binary record format: `[status:u8][length:u32][payload]`
- Async file reads/writes bridged to JS

**Why deferred:** Phase 1-2 (in-memory + snapshots) handles the primary use case — browser client with sync framework integration. Native OPFS file I/O is a later optimization.

---

## Dependency Order

```
1. Cargo workspace ────────────────── Phase 1
2. Conditional compilation ──────────┐
3. mpsc → polling channel ───────────┤
4. oxidb-wasm crate ─────────────────┤ → 2,3
5. wasm-pack build ──────────────────┘ → 4
6. JS API + npm package ────────────────┘ → 5
7. Snapshot export/import ────────────────┘ → 6
8. Auto-persist ────────────────────────────┘ → 7

  Phase 2
9. Sync framework interface ──────────────┘ → 8

  Phase 3 (Future)
10. Native OPFS StorageBackend ──────────── optional
```

## Key Points

1. **Start with `open_in_memory()`**: This method already exists and works. No need to implement file I/O for phase 1.
2. **`parking_lot` works on WASM**: Since 0.12, it uses `wasm`-compatible primitives.
3. **`rayon` has WASM support**: Can use `rayon` on wasm32 with `wasm-bindgen-rayon` if needed, but for phase 1 we skip it.
4. **Change stream is already sync**: Uses `mpsc::sync_channel`, which works on WASM (just no blocking receiver needed).
5. **WASM binary size**: Target < 3MB. Heavy deps like `pdf-extract`, `zip`, `zstd` are behind `#[cfg(not(wasm32))]`.
6. **OPFS limitation**: Only works on HTTPS/localhost, ~1GB on Safari, ~80% disk on Chrome.
7. **No threads on WASM**: TTL eviction, FTS indexing must use JS-side timers or `gloo-timers`.
8. **Migration path**: Existing file-based users can export/import data to browser format.
