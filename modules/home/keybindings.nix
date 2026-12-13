{ lib, ... }:
let
  # System Settings shortcuts on Space, by id: whether each is on, and its
  # modifier flags.
  spaceShortcuts = {
    # "Select the previous input source" (⌃Space) and "Select next source in
    # Input menu" (⌃⌥Space): tapping ⌘ switches input sources (darwin/kanata),
    # and macOS would take these keys before apps see them.
    "60" = {
      enabled = false;
      modifiers = 262144;
    };
    "61" = {
      enabled = false;
      modifiers = 786432;
    };
    # "Show Spotlight search" (⌘Space), the launcher (darwin/spotlight).
    "64" = {
      enabled = true;
      modifiers = 1048576;
    };
    # "Show Finder search window" (⌥⌘Space).
    "65" = {
      enabled = false;
      modifiers = 1572864;
    };
  };
in
{
  targets.darwin.keybindings = {
    "~f" = "moveWordForward:";
    "~F" = "moveWordForwardAndModifySelection:";
    "~b" = "moveWordBackward:";
    "~B" = "moveWordBackwardAndModifySelection:";
    "~d" = "deleteWordForward:";
    "~v" = "pageUp:";
    "~V" = "pageUpAndModifySelection:";
    "~<" = "moveToBeginningOfDocument:";
    "~>" = "moveToEndOfDocument:";
    "^ " = "setMark:";
    "^w" = "deleteToMark:";
    "~w" = [
      "selectToMark:"
      "copy:"
    ];
    "^x" = {
      "^x" = "swapWithMark:";
    };
  };

  home.activation.spaceShortcuts = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    ${lib.concatStrings (
      lib.mapAttrsToList (id: shortcut: ''
        run /usr/bin/defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add ${id} ${
          lib.escapeShellArg (
            lib.generators.toPlist { escape = true; } {
              inherit (shortcut) enabled;
              value = {
                parameters = [
                  32
                  49
                  shortcut.modifiers
                ];
                type = "standard";
              };
            }
          )
        }
      '') spaceShortcuts
    )}
    run /System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u
  '';
}
