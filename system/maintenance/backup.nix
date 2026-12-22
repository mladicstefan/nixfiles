let
  repository = "/var/lib/restic";
  passwordFile = "/var/lib/restic-password";
in
{
  systemd.tmpfiles.rules = [ "v ${repository} 0700 root root -" ];

  services.restic.backups.home = {
    inherit repository passwordFile;
    initialize = true;
    inhibitsSleep = true;
    paths = [ "/home/djamla" ];
    exclude = [
      "/home/djamla/.cache"
      "/home/djamla/.local/share/Trash"
      "/home/djamla/.local/share/containers"
      "node_modules"
      "*.qcow2"
    ];
    extraBackupArgs = [ "--exclude-caches" ];
    backupPrepareCommand = ''
      [ -s ${passwordFile} ] || (umask 077 && head -c 32 /dev/urandom | base64 > ${passwordFile})
    '';
    timerConfig = {
      OnCalendar = "weekly";
      Persistent = true;
    };
    pruneOpts = [ "--keep-weekly 3" ];
    checkOpts = [ "--read-data-subset=10%" ];
  };
  systemd.services.restic-backups-home.onFailure = [ "report-failure@%N.service" ];
}
