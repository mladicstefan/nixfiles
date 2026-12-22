{
  security.sudo = {
    enable = true;
    wheelNeedsPassword = true;
    extraConfig = ''
      Defaults env_keep += "SSH_AUTH_SOCK"
    '';
  };
}
