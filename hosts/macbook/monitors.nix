{ lib, username, ... }:

let
  internalPanel = {
    width = 3024;
    height = 1964;
    refreshRate = 120;
  };

  splitSideBySideOnlyWhenWiderThanTall = 1;
in
{
  home-manager.users.${username}.wayland.windowManager.hyprland.settings = {
    monitor = [
      {
        output = "eDP-1";
        mode = with internalPanel; "${toString width}x${toString height}@${toString refreshRate}";
        position = "auto-right";
        scale = 2;
      }
    ];

    env = [
      {
        _args = [
          "GDK_SCALE"
          "2"
        ];
      }
    ];

    config.dwindle.split_width_multiplier = lib.mkForce splitSideBySideOnlyWhenWiderThanTall;
  };
}
