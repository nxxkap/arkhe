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
  ];

  programs.git.settings.user = user;
  programs.jujutsu.settings.user = user;

  home.stateVersion = "26.11";
}
