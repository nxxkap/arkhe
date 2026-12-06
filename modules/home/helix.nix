{ perSystem, ... }:
{
  programs.helix = {
    enable = true;
    package = perSystem.helix.default;
    defaultEditor = true;
  };
}
