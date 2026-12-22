{ pkgs, ... }:
{
  programs.vscodium = {
    enable = true;
    argvSettings.password-store = "gnome-libsecret";
    profiles.default = {
      userSettings = {
        "notebook.lineNumbers" = "on";
        "explorer.confirmDelete" = false;
        "editor.formatOnSave" = true;
        "zig.zls.enabled" = "on";
      };
      extensions = with pkgs.vscode-extensions; [
        esbenp.prettier-vscode
        llvm-vs-code-extensions.lldb-dap
        ms-python.python
        ms-toolsai.jupyter
        vscodevim.vim
        ziglang.vscode-zig
      ];
    };
  };
}
