# Implementation Plan — WASM + OPFS Support

## Architecture
```
oxidb-wasm/
  src/
    lib.rs          — WASM exports, JS bindings
    opfs.rs         — OPFS file system wrapper
    storage.rs      — OPFS-backed storage layer
  Cargo.toml        — new crate
  build.rs          — WASM build script
```

---

## Step 1: OPFS Backend Implementation (1-2 days)

**Yapılacak:**
- `oxidb/src/storage/backends/opfs.rs` — OPFS-specific storage backend
- OPFS file handle management (open/close, caching)
- Read: `getFile()` → `arrayBuffer()` → deserialize
- Write: buffer → `write()` with batching (5-10ms coalescing)

**Dosya:** `oxidb/src/storage/backends/opfs.rs`

**Efor:** 1-2 gün

**Önemli:** OPFS read/write is async — `StorageTrait` interface'de async olmalı.

---

## Step 2: WASM Target Crate (0.5-1 day)

**Yapılacak:**
- New crate `oxidb-wasm` — re-exports `oxidb` types
- WASM export macros (`.export_name("create")` pattern)
- `use std::panic;` — panic hook setup
- No `tokio`, use `futures` runtime (browser-compatible)
- Config: remove server features (`tcp-server`, `tls`, `auth`) — WASM'de yok

**Dosya:** `oxidb-wasm/Cargo.toml`, `oxidb-wasm/src/lib.rs`

**Efor:** 0.5-1 gün

**Önemli:** `#[no_mangle]` exports, JS `import()` pattern.

---

## Step 3: WASM Build Pipeline (0.5 day)

**Yapılacak:**
- `.wasm` build target in `wasm-pack` or `wasm-bindgen`
- Bundle with JS glue code (`oxidb.js`) — import/export helpers
- ES module vs UMD output (ESM preferred)
- CDN-friendly builds: `npm run build:cdn`

**Dosya:** `wasm-pack`, `oxidb-wasm/build.rs`

**Efor:** 0.5 gün

**Önemli:** `wasm-bindgen` generates `.d.ts` types automatically.

---

## Step 4: JS/TS Bindings (0.5-1 day)

**Yapılacak:**
- `npm run build` — WASM build + JS glue code
- `oxidb.d.ts` — generated types from WASM exports
- Browser import: `import { oxidb } from 'oxidb'`
- Node.js fallback: use TCP client if not in browser

**Dosya:** `oxidb-wasm/bindings.js`, `oxidb-wasm/bindings.d.ts`

**Efor:** 0.5-1 gün

**Önemli:** `wasm-bindgen-cli` — auto-generates glue code.

---

## Step 5: Tests (1-2 days)

**Yapılacak:**
- `vitest` — run in browser context
- Playwright — end-to-end browser tests
- OPFS tests: `navigator.storage.getDirectory()` availability
- Edge cases: OPFS permissions denied, storage quota exceeded

**Efor:** 1-2 gün

---

## Summary

| Step | File(s) | Efor |
|------|---------|------|
| 1. OPFS backend | `oxidb/src/storage/backends/opfs.rs` | 1-2d |
| 2. WASM crate | `oxidb-wasm/` | 0.5-1d |
| 3. Build pipeline | `wasm-pack`, `build.rs` | 0.5d |
| 4. JS bindings | `oxidb-wasm/bindings.js` | 0.5-1d |
| 5. Tests | `oxidb-wasm/tests/` | 1-2d |

**Toplam: 4-6 gün**

---

## Known Challenges

1. **OPFS permissions** — user gesture required for `requestStorageAccess`. First connect() must be from click handler.
2. **Write batching** — OPFS is fast but not instant. Buffer writes 5-10ms to reduce IOPS.
3. **Large docs** — >1MB docs in WASM heap? Use OPFS blob references instead.
4. **Browser compatibility** — OPFS in Chrome/Edge/Firefox. Safari has partial support.

---

## Reference

- SQLite Wasm OPFS: https://www.sqlite.org/wasm/doc/trunk/toc.md — `.opfs` pattern
- `wasm-bindgen`: https://rustwasm.github.io/wasm-bindgen/ — JS/WASM interop
- `wasm-pack`: https://rustwasm.github.io/wasm-pack/ — WASM build tool
