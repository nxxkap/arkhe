{
  description = "arkhe";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    blueprint.url = "github:numtide/blueprint";
    blueprint.inputs.nixpkgs.follows = "nixpkgs";

    nix-darwin.url = "github:nix-darwin/nix-darwin/master";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";

    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    nix-homebrew.url = "github:zhaofengli/nix-homebrew";

    # No nixpkgs follows: helix.cachix.org only has builds against its own lock.
    helix.url = "github:helix-editor/helix";
  };

  outputs =
    inputs:
    inputs.blueprint {
      inherit inputs;
      systems = [ "aarch64-darwin" ];
    };
}
