{
  config,
  lib,
  pkgs,
  ...
}:
let
  # kanata only talks to the driver version it is built against.
  driver = pkgs.kanata.darwinDriver;

  # macOS activates a system extension only from an app under /Applications,
  # and a symlink into the store does not count. The version in the path makes
  # a driver update change the activation agent's plist, so nix-darwin reloads
  # the agent and the new driver is activated at once.
  managerDir = "/Applications/.Nix-Kanata";
  manager = "${managerDir}/${driver.version}/.Karabiner-VirtualHIDDevice-Manager.app";

  # Without a signature, macOS remembers Input Monitoring and Accessibility
  # permission by the binary's hash, which changes on every rebuild of kanata.
  # The copy runs as root, so it cannot live in /Applications, where admins can
  # write.
  kanataDir = "/Library/Application Support/Nix-Kanata";

  installKanata = pkgs.writeShellApplication {
    name = "install-kanata";
    runtimeInputs = with pkgs; [
      openssl
      rcodesign
    ];
    text = ''
      dir=$1
      mkdir -p "$dir"

      # A new certificate means granting the permissions again, so it never
      # expires in practice.
      if [ ! -e "$dir/codesign.key" ]; then
        (
          umask 077
          openssl req -quiet -x509 -newkey rsa:2048 -noenc -days 36500 \
            -subj "/CN=kanata local code signing" \
            -addext "keyUsage=critical,digitalSignature" \
            -addext "extendedKeyUsage=critical,codeSigning" \
            -keyout "$dir/codesign.key" -out "$dir/codesign.crt"
        )
        rm -f "$dir/kanata.store-path"
      fi

      if [ "$(cat "$dir/kanata.store-path" 2>/dev/null)" = ${pkgs.kanata} ]; then
        exit 0
      fi
      rcodesign sign \
        --pem-file "$dir/codesign.crt" --pem-file "$dir/codesign.key" \
        --binary-identifier kanata --timestamp-url none \
        ${lib.getExe pkgs.kanata} "$dir/kanata.new"
      chmod 755 "$dir/kanata.new"
      mv -f "$dir/kanata.new" "$dir/kanata"
      echo ${pkgs.kanata} >"$dir/kanata.store-path"

      # The daemon's plist names the copy, not the store, so it does not change
      # with kanata and nix-darwin would leave the old kanata running.
      launchctl kickstart -k system/${config.launchd.daemons.kanata.serviceConfig.Label} 2>/dev/null || true
    '';
  };

  restartKanata = pkgs.runCommandCC "kanata-restart" { meta.mainProgram = "kanata-restart"; } ''
    mkdir -p $out/bin
    $CC -Wall -Werror -o $out/bin/kanata-restart ${./kanata-restart.c}
  '';
in
{
  environment.systemPackages = [ pkgs.kanata ];

  system.activationScripts.preActivation.text = ''
    if [ ! -d ${manager} ]; then
      rm -rf ${managerDir}
      mkdir -p ${managerDir}/${driver.version}
      cp -R ${driver}/Applications/.Karabiner-VirtualHIDDevice-Manager.app ${managerDir}/${driver.version}/
    fi

    # activate runs with set -e, and kanata should not stop the whole switch.
    ${lib.getExe installKanata} ${lib.escapeShellArg kanataDir} ||
      echo "warning: failed to install kanata" >&2
  '';

  # activate does not exit until the driver is approved in System Settings, so
  # it runs in the user's session instead of blocking the activation script.
  launchd.user.agents.karabiner-vhid-manager.serviceConfig = {
    ProgramArguments = [
      "${manager}/Contents/MacOS/Karabiner-VirtualHIDDevice-Manager"
      "activate"
    ];
    RunAtLoad = true;
  };

  launchd.daemons.karabiner-vhid-daemon = {
    command = lib.escapeShellArg "${driver}/Library/Application Support/org.pqrs/Karabiner-DriverKit-VirtualHIDDevice/Applications/Karabiner-VirtualHIDDevice-Daemon.app/Contents/MacOS/Karabiner-VirtualHIDDevice-Daemon";
    serviceConfig = {
      KeepAlive = true;
      ProcessType = "Interactive";
    };
  };

  # A daemon, because only root can connect to the driver daemon.
  launchd.daemons.kanata = {
    command = "${lib.escapeShellArg "${kanataDir}/kanata"} --cfg ${./kanata.kbd} --no-wait";
    serviceConfig = {
      # kanata exits with an error until it has Input Monitoring and
      # Accessibility permission, and exits successfully only on the emergency
      # exit (LCtrl+Space+Escape), which should leave it stopped.
      KeepAlive.SuccessfulExit = false;
      ProcessType = "Interactive";
      # Errors only: the driver library prints a status line to stdout twice a
      # second.
      StandardErrorPath = "/var/log/kanata.log";
    };
  };

  # kanata seizes only the keyboards there when it starts, which leaves out those
  # that connect later, such as a Bluetooth keyboard after boot.
  launchd.daemons.kanata-restart.serviceConfig = {
    ProgramArguments = [
      (lib.getExe restartKanata)
      "system/${config.launchd.daemons.kanata.serviceConfig.Label}"
    ];
    # By transport, which leaves out the built-in keyboard, there when kanata
    # starts, and Karabiner's virtual keyboard.
    LaunchEvents."com.apple.iokit.matching" =
      lib.genAttrs
        [
          "USB"
          "Bluetooth"
          "Bluetooth Low Energy"
        ]
        (transport: {
          IOProviderClass = "IOHIDDevice";
          DeviceUsagePage = 1;
          DeviceUsage = 6;
          IOPropertyMatch.Transport = transport;
          IOMatchLaunchStream = true;
        });
  };
}
