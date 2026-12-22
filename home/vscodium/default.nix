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
        ms-python.black-formatter
        ms-python.debugpy
        ms-python.python
        ms-python.vscode-python-envs
        ms-toolsai.jupyter
        ms-toolsai.jupyter-keymap
        ms-toolsai.jupyter-renderers
        ms-toolsai.vscode-jupyter-cell-tags
        ms-toolsai.vscode-jupyter-slideshow
        vscodevim.vim
        ziglang.vscode-zig
      ];
    };
  };
}
