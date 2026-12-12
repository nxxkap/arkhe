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

5. Allow kanata, which nix-darwin cannot do on its own.
   - System Settings > General > Login Items & Extensions > Extensions > `.Karabiner-VirtualHIDDevice-Manager`: turn on Driver Extension, then click Done. Keyboard Setup Assistant may open.
   - System Settings > Privacy & Security > Input Monitoring and Accessibility: allow `/Library/Application Support/Nix-Kanata/kanata`.

6. Set up macSKK, which nix-darwin cannot do on its own.
   - System Settings > Keyboard > Text Input > Input Sources > Edit…: add ひらがな and ABC from macSKK, and remove Japanese – Romaji.
   - Switch to macSKK once, which creates its dictionary folder, then download a dictionary into it. The terminal may ask for access to data from other apps.

     ```bash
     curl -fL https://skk-dev.github.io/dict/SKK-JISYO.L.gz | gunzip > ~/Library/Containers/net.mtgto.inputmethod.macSKK/Data/Documents/Dictionaries/SKK-JISYO.L
     ```

   - Input menu > Preferences… > Dictionaries: turn on `SKK-JISYO.L`.
