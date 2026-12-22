{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    claude-code
    gdb
    gh
    git
    hyperfine
    perf
    rizin
    strace
  ];
}
