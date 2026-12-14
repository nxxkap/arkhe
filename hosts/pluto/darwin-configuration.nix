{ flake, ... }:
{
  imports = with flake.darwinModules; [
    nix
    zsh
    appearance
    keyboard
    trackpad
    mouse
    dock
    finder
    screenshot
    spotlight
    helix
    homebrew
    macskk
    rex
    kanata
    proton-mail
    proton-pass
    proton-vpn
    zen
    figma
    slack
    spotify
  ];

  nixpkgs.hostPlatform = "aarch64-darwin";

  system.primaryUser = "nxxkap";
  # blueprint does not set this, and Home Manager derives homeDirectory from it.
  users.users.nxxkap.home = "/Users/nxxkap";

  home-manager.backupFileExtension = "hm-backup";

  system.stateVersion = 7;
}
