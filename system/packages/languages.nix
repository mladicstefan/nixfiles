{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    black
    bun
    go
    jdk
    nodejs
    opam
    pipx
    pyright
    python3
    rustup
    stylua
    tree-sitter
    typst
    uv
    zig
    zls
  ];
}
