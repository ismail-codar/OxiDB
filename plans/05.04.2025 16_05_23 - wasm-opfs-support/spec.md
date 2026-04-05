---
name: WebAssembly + OPFS Backend
description: Browser support via WebAssembly and OPFS persistence
type: project
---

**Amaç:** OxiDB'i tarayıcıda WebAssembly ile çalıştırabilir hale getirmek ve verileri OPFS'de saklamak.

**Kapsam:**
- `oxidb-wasm` crate (WASM target için yeni crate)
- OPFS backend implementasyonu
- Client FFI'nin WASM export'ları
- JavaScript/TypeScript bindings

**Gereksinimler:**
- WebAssembly target: `wasm32-unknown-unknown`
- OPFS: `OriginPrivateFileSystemDirectoryHandle` API
- SQLite Wasm pattern: WASM memory'de state, OPFS'de disk
- Zero-copy reads: mmap yerine OPFS read operations
- Write buffering: in-memory write-ahead log + async flush to OPFS

**Kısıtlamalar:**
- OPFS sadece `readFile`/`writeFile`/`getFile`/`getDirectory` destekliyor
- SQLite Wasm'in `.opfs` pattern'ı reference olarak kullanılabilir
- WASM heap limit (genelde 4-64 MiB) — büyük doc'lar için OPFS blob reference pattern gerekli
- Async-only API: WASM'de `await` gerekiyor, blocking ops yok
- Browser compatibility: OPFS supports in modern browsers (Chrome/Edge/Firefox)

**Başarı kriterleri:**
- `npm run build:wasm` → `oxidb.wasm` (WASM build works)
- `import { oxidb } from 'oxidb'` — browser'da import çalışır
- `db = await oxidb.connect('mydb')` — OPFS'de açılır/kaydedilir
- Basit CRUD: `create`, `find`, `update`, `delete` — tümü async
- `npm run test:browser` — test suite passes in browser (Vitest + Playwright)
- Bundle size: < 200 KB gzipped (core engine only, no server features)

**Notlar:**
- `tokio` yerine `futures` crate kullan
- `std::fs` yerine OPFS file ops wrapper
- SCRAM auth, TLS, TCP server — bunlar WASM'de yok, skip et
