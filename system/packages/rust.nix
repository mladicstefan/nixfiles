{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    asm-lsp
    cargo-audit
    cargo-deny
    cargo-edit
    cargo-expand
    cargo-flamegraph
    cargo-fuzz
    cargo-lambda
    cargo-machete
    cargo-nextest
    cargo-udeps
    cargo-watch
    evcxr
    mdbook
    mdbook-linkcheck2
    samply
    scraper
  ];
}
