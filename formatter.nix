{ pkgs, ... }:
pkgs.treefmt.withConfig {
  name = "arkhe-fmt";

  runtimeInputs = with pkgs; [
    nixfmt
    bun
  ];

  settings = {
    on-unmatched = "info";
    # With --stdin, treefmt skips git/jj root detection and falls back to the
    # config file's directory, which is in /nix/store.
    # https://github.com/numtide/treefmt/issues/733
    tree-root-file = "flake.nix";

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
