# arkhe

My declarative macOS configuration, built with [Lix](https://lix.systems/), [nix-darwin](https://github.com/nix-darwin/nix-darwin) and [Home Manager](https://github.com/nix-community/home-manager).

The repository layout follows the [folder structure](https://numtide.github.io/blueprint/main/getting-started/folder_structure/) of [blueprint](https://github.com/numtide/blueprint).

## Setup

1. [Install the Command Line Tools](https://developer.apple.com/documentation/xcode/installing-the-command-line-tools/) (for `git`).

2. [Install Lix](https://lix.systems/install/).

3. Clone this repository.

   ```bash
   git clone https://github.com/nxxkap/arkhe.git ~/arkhe
   ```

4. [Install nix-darwin](https://github.com/nix-darwin/nix-darwin#step-2-installing-nix-darwin), passing `--flake ~/arkhe#pluto` to `darwin-rebuild switch`.
