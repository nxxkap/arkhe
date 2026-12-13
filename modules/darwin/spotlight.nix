{
  system.defaults.CustomUserPreferences."com.apple.Spotlight" = {
    # The result sources to hide, despite the name. Apps stay the only results
    # because System.applications is left out; an app that starts adding
    # results shows up until its bundle ID is listed here.
    EnabledPreferenceRules = [
      "Custom.relatedContents"
      "System.files"
      "System.folders"
      "System.iphoneApps"
      "System.menuItems"
      "com.anthropic.claudefordesktop"
      "com.apple.AddressBook"
      "com.apple.AppStore"
      "com.apple.Dictionary"
      "com.apple.MobileSMS"
      "com.apple.Music"
      "com.apple.Notes"
      "com.apple.Photos"
      "com.apple.Safari"
      "com.apple.VoiceMemos"
      "com.apple.calculator"
      "com.apple.games"
      "com.apple.helpviewer"
      "com.apple.iBooksX"
      "com.apple.iCal"
      "com.apple.mail"
      "com.apple.mobilephone"
      "com.apple.podcasts"
      "com.apple.reminders"
      "com.apple.shortcuts"
      "com.apple.stocks"
      "com.apple.systempreferences"
      "com.apple.tips"
    ];
    PasteboardHistoryEnabled = false;
  };
}
