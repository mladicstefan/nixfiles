{
  boot.kernel.sysctl = {
    "fs.inotify.max_user_instances" = 1024;
    "fs.inotify.max_user_watches" = 524288;
    "vm.max_map_count" = 1048576;
    "net.ipv4.tcp_keepalive_time" = 120;
    "kernel.sysrq" = 16;
    "fs.aio-max-nr" = 1048576;
  };
}
