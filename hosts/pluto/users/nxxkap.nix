{ flake, ... }:
let
  user = {
    name = "nxxkap";
    email = "hlzhn5.github@snitchedxn.me";
  };
in
{
  imports = with flake.homeModules; [
    nix
    git
    jujutsu
    gh
    helix
    zsh
    ripgrep
    fd
    fzf
    zoxide
    bat
    eza
    jq
    keybindings
  ];

  programs.git.settings.user = user;
  programs.jujutsu.settings.user = user;

  home.stateVersion = "26.11";
}
