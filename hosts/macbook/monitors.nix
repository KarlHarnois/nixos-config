{ username, ... }:

{
  home-manager.users.${username}.wayland.windowManager.hyprland.settings = {
    # The display driver crops the notch by default, leaving 3024x1890 of the 3024x1964 panel.
    monitor = [
      {
        output = "eDP-1";
        mode = "3024x1890@120";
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
