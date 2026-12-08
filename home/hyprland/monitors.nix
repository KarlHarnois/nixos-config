{ osConfig, ... }:

let
  asusDesktopWidth = 2560.0;

  asusResolutions = {
    "6k" = {
      width = 6016;
      height = 3384;
    };
    "4k" = {
      width = 3840;
      height = 2160;
    };
  };

  asusResolution = asusResolutions.${osConfig.monitors.asusPa32qcv.resolution};

  lgUltrawide = {
    output = "desc:LG Electronics LG ULTRAWIDE";
    mode = "preferred";
    position = "0x0";
    scale = 1.25;
  };

  asusPa32qcv = {
    output = "desc:ASUSTek COMPUTER INC PA32QCV W7LMSB026073";
    mode = "${toString asusResolution.width}x${toString asusResolution.height}@60";
    position = "0x0";
    scale = asusResolution.width / asusDesktopWidth;
    bitdepth = 10;
  };

  splitAsusHalvesSideBySide = 1.5;
in
{
  wayland.windowManager.hyprland.settings = {
    monitor = [
      lgUltrawide
      asusPa32qcv
    ];

    config.dwindle.split_width_multiplier = splitAsusHalvesSideBySide;
  };
}
