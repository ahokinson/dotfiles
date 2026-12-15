/**
  Provide Go, Rust, JavaScript, Python and Zig toolchains and their package
  managers.
*/
{ pkgs, ... }:
with pkgs;
[
  bun
  cargo
  clippy
  go
  nodejs
  pnpm
  python3
  rust-analyzer
  rustc
  rustfmt
  zig
]
