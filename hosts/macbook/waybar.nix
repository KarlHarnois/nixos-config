{
  config,
  lib,
  username,
  ...
}:

let
  croppedPanelHeight = 1890;
  fullPanelHeight = 1964;
  panelScale = 2;
  notchStripHeight = (fullPanelHeight - croppedPanelHeight) / panelScale;
  homeConfig = config.home-manager.users.${username};
  windowGapBelowBar = homeConfig.wayland.windowManager.hyprland.settings.config.general.gaps_out.top;
  barHeight = homeConfig.programs.waybar.settings.mainBar.height;
  marginCenteringBarInNotchStrip = (notchStripHeight - barHeight) / 2;
  opticalCenteringNudge = 1;
  spaceItem = "21px";
in
{
  home-manager.users.${username}.programs.waybar = {
    settings.mainBar = {
      margin-top = marginCenteringBarInNotchStrip + opticalCenteringNudge;
      margin-bottom = marginCenteringBarInNotchStrip - opticalCenteringNudge - windowGapBelowBar;
      modules-center = lib.mkForce [ ];
      modules-right = lib.mkForce [
        "group/indicators"
        "group/status"
        "clock#time"
      ];
      "group/status".modules = lib.mkForce [
        "pulseaudio"
        "battery"
      ];
    };

    style = ''
      #clock.time {
        margin-left: ${spaceItem};
      }
    '';
  };
}
