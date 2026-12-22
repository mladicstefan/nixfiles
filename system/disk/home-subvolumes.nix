{
  systemd.tmpfiles.rules = [
    "v /home/.snapshots 0750 root root -"
    "v /home/djamla/.cache 0700 djamla users -"
  ];
}
