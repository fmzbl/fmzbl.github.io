#!/bin/sh
# Install the standalone Fresco Script CLI (fresco-script) from source.
set -eu

if ! command -v cargo >/dev/null 2>&1; then
  if [ -x "$HOME/.cargo/bin/cargo" ]; then
    PATH="$HOME/.cargo/bin:$PATH"
  else
    echo "Rust not found. Installing Rust with rustup…" >&2
    if ! command -v curl >/dev/null 2>&1; then
      echo "curl is required to install Rust. Install curl and Rust, then run this again." >&2
      exit 1
    fi
    curl --proto '=https' --tlsv1.2 -fsSL https://sh.rustup.rs | sh -s -- -y --profile minimal --default-toolchain stable >/dev/null
    PATH="$HOME/.cargo/bin:$PATH"
    export PATH
  fi
fi

echo "Installing Fresco Script (fresco-script)…" >&2
cargo install --git https://github.com/fmzbl/fresco-script.git --locked --bin fresco-script --force
echo "Installed. Run: fresco-script --help" >&2
