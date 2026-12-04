# List the available recipes
default:
    @just --list

# Run every check
check: fmt-check lint test doc

# Build all crates
build:
    cargo build --workspace --all-targets --locked

# Run all tests, including doc tests
test:
    cargo test --workspace --locked

# Format all code
fmt:
    cargo fmt --all

# Check formatting without changing files
fmt-check:
    cargo fmt --all --check

# Run clippy, denying warnings
lint:
    cargo clippy --workspace --all-targets --locked -- -D warnings

# Build the docs, denying warnings
doc:
    RUSTDOCFLAGS="-D warnings" cargo doc --workspace --no-deps --locked

# Remove build output
clean:
    cargo clean
