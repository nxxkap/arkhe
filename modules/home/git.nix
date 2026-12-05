{
  programs.git = {
    enable = true;
    settings = {
      init.defaultBranch = "main";
    };
    ignores = [ ".DS_Store" ];
  };
}
