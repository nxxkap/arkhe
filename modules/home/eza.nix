{
  programs.eza = {
    enable = true;
    # The integration aliases ls and friends to eza. Coding agents can copy
    # shell aliases into their own shell, where eza's output and flags differ
    # from ls.
    enableZshIntegration = false;
  };
}
