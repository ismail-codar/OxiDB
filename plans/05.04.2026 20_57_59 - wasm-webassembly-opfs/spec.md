# Spec: WebAssembly Support (Browser) + OPFS Backend

## Amaç

OxiDB'yi tarayıcıda çalışacak şekilde WebAssembly (wasm32-unknown-unknown) hedefi ile derlemek ve kalıcı depolama için OPFS (Origin Private File System) backend'i eklemek. Bu sayede OxiDB, PowerSync / Electric SQL gibi senkronizasyon framework'leri ile entegre edilebilen bir **istemci tarafı yerel veritabanı** olarak kullanılabilecek.

## Kapsam

1. **`wasm` Cargo özelliği**: `#[cfg(feature = "wasm")]` ile tarayıcı uyumlu derleme — `std::thread`, `std::fs`, `memmap2`, `parking_lot` gibi `std` bağımlılıklarını devre dışı bırak.
2. **`wasm-bindgen` FFI katmanı**: JavaScript tarafına JSON tabanlı API (connect, insert, find, update, delete, transaction, changeStream).
3. **OPFS Storage backend**: `StorageBackend::Opfs(OplsStorage)` ve `WalBackend::Opfs(OpfsWal)` varyantları — dosya I/O yerine JavaScript tarafında OPFS `FileSystemWritableFileStream` / `FileSystemDirectoryHandle` kullanan async köprü.
4. **Değişiklik Akışı (Change Stream)**: JavaScript tarafına `Observable` / `EventTarget` ile document değişikliklerini yayınlama — PowerSync/Electric SQL sync connector'ları için birincil giriş noktası.
5. **OPFS WAL backend**: Tarayıcıda OPFS üzerinde write-ahead log.
6. **npm paketi**: `oxidb` npm paketi — `.wasm`, TypeScript typings, ve OPFS worker entegrasyonu.

**Kapsam dışı**:
- Node.js kullanımı (mevcut C FFI yeterli)
- Worker_threads / SharedArrayBuffer optimizasyonları (ilk aşama)
- Server-side WebSocket protocolü (tarayıcıda REST/JSON arayüzü yeterli)

## Gereksinimler

- `wasm32-unknown-unknown` hedefi ile derlenebilir workspace
- `wasm-bindgen` + `wasm-bindgen-futures` async/await desteği
- OPFS erişimi için `web-sys` (FileSystem API) bağımlılığı
- JavaScript API: `OxiDb.open()`, `.insert()`, `.find()`, `.update()`, `.delete()`, `.transaction()`, `.watch()`
- Auto-sync mode: OPFS'de `getDirectoryHandle` + `getFileHandle` ile dosya bazlı kalıcılık
- Change stream: `ReadableStream` veya `EventTarget` üzerinden gerçek zamanlı bildirim
- Değişiklik log formatı: `{ op: "insert"|"update"|"delete", collection, docId, doc?, timestamp }`

## Kısıtlamalar

- OPFS, **async** bir API'dir; Rust tarafı `wasm-bindgen-futures` bridge ile çalışmalı
- Tarayıcıda `std::thread`, `parking_lot`, `memmap2`, `rayon` kullanılamaz → `Mutex` → `gloo` / `web_sys` + WASM-safe mutex
- `.wasm` binary boyutu < 3 MB (sıkıştırılmamış) hedefi
- OPFS, sadece HTTPS / localhost'ta kullanılabilir
- OPFS boyut sınırları: Chrome ~%80 disk alanı, Firefox ~50GB, Safari ~1GB
- Sync framework entegrasyonu: PowerSync/Electric SQL protokolü bu aşamada implemente edilmez; yalnızca **change stream** arayüzü sağlanır

## Başarı Kriterleri

1. `cargo build --target wasm32-unknown-unknown --features wasm` başarılı derlenir
2. npm paketi kurulup tarayıcıda `OxiDb` instance'ı açılabilir
3. CRUD işlemleri OPFS'de kalıcı olarak çalışır (sayfa yenilendiğinde veriler korunur)
4. Change stream ile yapılan değişiklikler JavaScript'e anlık yayınlama yapılır
5. `.wasm` boyutu < 3 MB (sıkıştırılmamış)
6. Mevcut engine test'lerinin %80+ wasm compatible versiyonu geçer
7. Change stream output formatı PowerSync/Electric SQL connector'larına uygun yapıda
