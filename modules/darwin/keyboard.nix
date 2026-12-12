{
  system.defaults.NSGlobalDomain = {
    # Below the System Settings minimums (2 and 15), which only defaults can set.
    # InitialKeyRepeat stops short of 0, where a single keypress would repeat.
    KeyRepeat = 1;
    InitialKeyRepeat = 10;
    # Holding a letter key repeats it instead of opening the accent picker.
    ApplePressAndHoldEnabled = false;
  };

  system.defaults.hitoolbox.AppleFnUsageType = "Do Nothing";
}
