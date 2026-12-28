
## Project Stack: Rust (Axum / Actix-web / CLI)
- **Standards:** Avoid `.unwrap()` in production paths; propagate errors via `Result<T, E>`.
- **Verification:** Run `cargo fmt --check`, `cargo clippy -- -D warnings`, and `cargo test` before completing any task.
