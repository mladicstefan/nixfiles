{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    awscli2
    containerlab
    docker-compose
  ];
}
