{ lib, username, ... }:

let
  inherit (lib.generators) mkLuaInline;

  laptopMonitor = {
    output = "eDP-1";
    mode = "preferred";
    position = "auto-right";
  };

  deskScale = 2;
  mobileScale = 1.6;

  toggleLaptopScale = ''
    function()
      local laptop = hl.get_monitor("${laptopMonitor.output}")
      local scale = laptop.scale == ${toString deskScale} and ${toString mobileScale} or ${toString deskScale}
      hl.monitor({
        output = "${laptopMonitor.output}",
        mode = "${laptopMonitor.mode}",
        position = "${laptopMonitor.position}",
        scale = scale,
      })
      hl.exec_cmd("notify-send -u low 'Laptop scaling set to " .. scale .. "x'")
    end'';
in
{
  home-manager.users.${username}.wayland.windowManager.hyprland.settings = {
    monitor = [
      (laptopMonitor // { scale = deskScale; })
      {
        output = "desc:ASUSTek COMPUTER INC PA32QCV W7LMSB026073";
        mode = "6016x3384@60";
        position = "0x0";
        scale = 2.35;
        bitdepth = 10;
      }
    ];

    bind = [
      {
        _args = [
          "SUPER + ALT + 0"
          (mkLuaInline toggleLaptopScale)
        ];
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
