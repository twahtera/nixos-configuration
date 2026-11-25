{ pkgs, lib, config, ... }:

{
  services.xserver.serverFlagsSection = ''
        Option "BlankTime" "0"
        Option "StandbyTime" "0"
        Option "SuspendTime" "0"
        Option "OffTime" "0"
      '';

  home-manager.users.${config.my.userName}.services.xidlehook = {
    enable = true;
    not-when-audio = true;       # don't blank while anything is playing sound
    not-when-fullscreen = true;  # don't blank while a window is fullscreen
    timers = [
      {
        delay = 600;
        command = "${pkgs.xorg.xset}/bin/xset dpms force off";
      }
    ];
  };
}
