{ lib, ... }:
let
  # "Select the previous input source" (⌃Space) and "Select next source in Input
  # menu" (⌃⌥Space) in System Settings, by id and modifier flags.
  inputSourceShortcuts = {
    "60" = 262144;
    "61" = 786432;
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

  # Tapping ⌘ switches input sources (darwin/kanata), and macOS would take these
  # keys before apps see them.
  home.activation.disableInputSourceShortcuts = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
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
      '') inputSourceShortcuts
    )}
    run /System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u
  '';
}
