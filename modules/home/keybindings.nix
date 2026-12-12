{ lib, ... }:
let
  # System Settings shortcuts on Space to turn off, by id and modifier flags.
  disabledSpaceShortcuts = {
    # "Select the previous input source" (⌃Space) and "Select next source in
    # Input menu" (⌃⌥Space): tapping ⌘ switches input sources (darwin/kanata),
    # and macOS would take these keys before apps see them.
    "60" = 262144;
    "61" = 786432;
    # "Show Finder search window" (⌥⌘Space).
    "65" = 1572864;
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

  home.activation.disableSpaceShortcuts = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    ${lib.concatStrings (
      lib.mapAttrsToList (id: modifiers: ''
        run /usr/bin/defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add ${id} ${
          lib.escapeShellArg (
            lib.generators.toPlist { escape = true; } {
              enabled = false;
              value = {
                parameters = [
                  32
                  49
                  modifiers
                ];
                type = "standard";
              };
            }
          )
        }
      '') disabledSpaceShortcuts
    )}
    run /System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u
  '';
}
