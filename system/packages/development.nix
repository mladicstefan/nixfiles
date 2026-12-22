{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    gdb
    gh
    git
    hyperfine
    perf
    rizin
    strace
  ];
}
