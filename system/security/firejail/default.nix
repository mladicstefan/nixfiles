{ lib, pkgs, ... }:
{
  programs.firejail.enable = true;
  security.wrappers.firejail.source = lib.mkForce (
    lib.getExe (
      pkgs.firejail.overrideAttrs (old: {
        postInstall = old.postInstall + ''
          substituteInPlace $out/etc/firejail/firejail.config \
            --replace-fail "# force-nonewprivs no" "force-nonewprivs yes" \
            --replace-fail "# join yes" "join no"
        '';
      })
    )
  );
}
