{
  systemd.services."microvm@".serviceConfig = {
    TemporaryFileSystem = "/var/lib/microvms:ro";
    BindPaths = "/var/lib/microvms/%i";
    PrivatePIDs = true;
    NoNewPrivileges = true;
  };
}
