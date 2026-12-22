{
  programs.zsh.syntaxHighlighting = {
    enable = true;
    styles = {
      command = "fg=green,bold";
      alias = "fg=cyan";
      builtin = "fg=green";
      function = "fg=blue";
      command-substitution = "fg=magenta";
      path = "fg=cyan,underline";
      globbing = "fg=yellow";
      history-expansion = "fg=blue,bold";
      single-hyphen-option = "fg=yellow";
      double-hyphen-option = "fg=yellow";
    };
  };
}
