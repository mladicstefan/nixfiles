{
  programs.git = {
    enable = true;
    includes = [ { path = "~/.config/git/identity"; } ];
    ignores = [ "**/.claude/settings.local.json" ];
    settings.init.defaultObjectFormat = "sha256";
  };
}
