{ osConfig, ... }:

let
  inherit (osConfig) theme;

  centeredFloatingRule = name: classPattern: size: {
    inherit name size;
    match.class = classPattern;
    float = true;
    center = true;
  };

  floatingPanelRule =
    centeredFloatingRule "floating-panels"
      "^(local\\.(bluetui|clipse|impala|login-picker|wiremix)|1[pP]assword)$"
      "800 600";

  menuRule = name: centeredFloatingRule name "^local\\.${name}$";
in
{
  wayland.windowManager.hyprland.settings = {
    config = {
      general.col = {
        active_border = theme.focusedBorder.rgb;
        inactive_border = theme.palette.separator.rgb;
      };

      decoration = {
        shadow.enabled = false;

        blur.enabled = false;
      };
    };

    window_rule = [
      floatingPanelRule
      (menuRule "power-menu" "400 260")
      (menuRule "app-launcher" "400 460")
    ];
  };
}
