{
  boot = {
    loader = {
      timeout = 3;
      efi = {
        canTouchEfiVariables = true;
        efiSysMountPoint = "/efi";
      };
    };
    lanzaboote.settings = {
      editor = false;
      console-mode = "max";
    };
  };
}
