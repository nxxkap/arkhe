{ pkgs, ... }:
pkgs.treefmt.withConfig {
  name = "arkhe-fmt";

  runtimeInputs = with pkgs; [
    nixfmt
    bun
  ];

  settings = {
    on-unmatched = "info";

    formatter.nixfmt = {
      command = "nixfmt";
      includes = [ "*.nix" ];
    };

    formatter.bun = {
      command = "bun";
      options = [ "fmt" ];
      includes = [ "*.md" ];
    };
  };
}
