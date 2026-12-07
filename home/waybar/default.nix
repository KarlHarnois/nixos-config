{ lib, osConfig, ... }:

let
  inherit (osConfig) theme;
in
{
  imports = [
    ./clock.nix
    ./indicators.nix
    ./status.nix
    ./voxtype.nix
    ./workspaces.nix
  ];

  designSystem.waybar = {
    style = "borderless";

    colors = lib.optionalAttrs (!theme.designSystemColors) {
      "color.surface.base" = theme.palette.background.hex;
      "color.border.default" = theme.palette.separator.hex;
      "color.text.primary" = theme.palette.foreground.hex;
      "color.text.secondary" = "mix(@color_text_primary, @color_surface_base, 0.3)";
      "color.text.inverse" = theme.palette.background.hex;
      "color.focus" = theme.palette.accent.hex;
    };
  };

  programs.waybar = {
    enable = true;
    systemd.enable = true;

    settings.mainBar = {
      height = 17;
      margin-left = 14;
      margin-right = 14;
      reload_style_on_change = true;

      modules-left = [ "hyprland/workspaces" ];
      modules-center = [ "clock#time" ];
      modules-right = [
        "group/indicators"
        "group/status"
      ];
    };

    style = ''
      * {
        font-size: 13px;
      }

      label,
      button {
        min-height: 17px;
      }

      tooltip {
        background-color: @color_surface_raised;
        border: 1px solid @color_border_default;
        border-radius: 4px;
      }
    '';
  };
}
