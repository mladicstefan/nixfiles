{ lib, pkgs, ... }:
{
  services.ollama = {
    enable = true;
    package = pkgs.ollama-cpu;
    host = "127.0.0.1";
  };
  systemd.services.ollama.wantedBy = lib.mkForce [ ];
}
