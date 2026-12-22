{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    dnsutils
    iperf3
    nmap
    tcpdump
    traceroute
    wavemon
    websocat
    wget
    whois
  ];
}
