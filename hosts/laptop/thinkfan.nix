{
  services.thinkfan = {
    enable = true;
    extraArgs = [
      "-b"
      "0"
    ];
    sensors = [
      {
        type = "tpacpi";
        query = "/proc/acpi/ibm/thermal";
        indices = [
          0
          2
          4
          5
          6
        ];
      }
      {
        type = "hwmon";
        query = "/sys/class/hwmon";
        name = "nvme";
        indices = [ 1 ];
        correction = [ 15 ];
      }
    ];
    levels = [
      [
        0
        0
        42
      ]
      [
        1
        40
        50
      ]
      [
        2
        48
        55
      ]
      [
        3
        53
        60
      ]
      [
        5
        58
        68
      ]
      [
        7
        65
        78
      ]
      [
        "level full-speed"
        75
        32767
      ]
    ];
  };
}
