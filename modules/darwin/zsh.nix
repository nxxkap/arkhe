{
  # Without this, /etc/zshrc does not load the nix-darwin environment (PATH etc.).
  programs.zsh.enable = true;
  # Home Manager runs compinit in ~/.zshrc after adding its completions to
  # fpath, so running it in /etc/zshrc as well only slows down startup.
  programs.zsh.enableCompletion = false;
}
