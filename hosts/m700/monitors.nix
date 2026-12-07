{ username, ... }:

{
  home-manager.users.${username}.wayland.windowManager.hyprland.settings.monitor = [
    {
      output = "desc:ASUSTek COMPUTER INC PA32QCV W7LMSB026073";
      mode = "3840x2160@60";
      position = "0x0";
      scale = 1.5;
      bitdepth = 10;
    }
  ];
}
