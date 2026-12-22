{ lib, pkgs, ... }:
{
  security.apparmor = {
    policies.dnsmasq.path = pkgs.runCommand "apparmor-dnsmasq" { } ''
      substitute ${pkgs.apparmor-profiles}/etc/apparmor.d/usr.sbin.dnsmasq $out \
        --replace-fail "profile dnsmasq /usr/{bin,sbin}/dnsmasq" "profile dnsmasq ${lib.getExe pkgs.dnsmasq}" \
        --replace-fail "/usr/libexec/libvirt_leaseshelper" "${pkgs.libvirt}/libexec/libvirt_leaseshelper"
    '';
    includes."local/usr.sbin.dnsmasq" = ''
      ${pkgs.bashInteractive}/bin/{ba,}sh ix,
      /systemd/journal/dev-log w,
    '';
  };
}
