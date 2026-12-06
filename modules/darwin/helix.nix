{
  # Helix's CI pushes every master build here, so updates need no local
  # compile. The Helix flake's own nixConfig does not apply to flake inputs.
  nix.settings = {
    extra-substituters = [ "https://helix.cachix.org" ];
    extra-trusted-public-keys = [
      "helix.cachix.org-1:ejp9KQpR1FBI2onstMQ34yogDm4OgU2ru6lIwPvuCVs="
    ];
  };
}
