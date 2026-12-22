{
  boot = {
    consoleLogLevel = 3;
    kernelParams = [
      "quiet"
      "slab_nomerge"
      "init_on_alloc=1"
      "init_on_free=1"
      "page_alloc.shuffle=1"
      "randomize_kstack_offset=on"
      "vsyscall=none"
      "hash_pointers=always"
      "iommu.strict=1"
      "zswap.enabled=0"
    ];
  };
}
