{ username, ... }:

let
  notchlessPanel = {
    width = 3024;
    height = 1890;
    refreshRate = 120;
  };
in
{
  home-manager.users.${username}.wayland.windowManager.hyprland.settings = {
    monitor = [
      {
        output = "eDP-1";
        mode = with notchlessPanel; "${toString width}x${toString height}@${toString refreshRate}";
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
  };
}
