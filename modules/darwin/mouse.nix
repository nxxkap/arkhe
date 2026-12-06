{
  system.defaults = {
    magicmouse.MouseButtonMode = "TwoButton";
    # nix-darwin writes com.apple.driver.AppleMultitouchMouse.mouse, but System
    # Settings on macOS 26 writes this domain instead.
    CustomUserPreferences."com.apple.driver.AppleBluetoothMultitouch.mouse".MouseButtonMode =
      "TwoButton";

    NSGlobalDomain.AppleEnableMouseSwipeNavigateWithScrolls = true;
  };
}
