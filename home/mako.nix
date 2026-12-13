{
  config,
  lib,
  osConfig,
  pkgs,
  ...
}:

let
  inherit (osConfig) theme;
  inherit (config.wayland.windowManager.hyprland.settings.config) general decoration;

  cssSides = [
    "top"
    "right"
    "bottom"
    "left"
  ];
  windowGaps = lib.concatMapStringsSep "," (side: toString general.gaps_out.${side}) cssSides;
  windowPadding = config.programs.ghostty.settings.window-padding-x;

  notificationHistory = pkgs.writeShellScriptBin "notification-history" ''
    history_file=$(${pkgs.coreutils}/bin/mktemp --suffix=.json)
    trap '${pkgs.coreutils}/bin/rm -f "$history_file"' EXIT

    ${pkgs.mako}/bin/makoctl history -j \
      | ${pkgs.jq}/bin/jq 'map({id, app: .app_name, urgency, summary, body})' \
      > "$history_file"

    ${pkgs.tabiew}/bin/tw -f json "$history_file"
  '';
in
{
  home.packages = [
    pkgs.libnotify
    notificationHistory
  ];

  services.mako = {
    enable = true;

    settings = {
      font = "${theme.font} 11";
      background-color = theme.palette.background.hex;
      text-color = theme.palette.foreground.hex;
      border-color = theme.focusedBorder.hex;
      border-size = general.border_size;
      border-radius = decoration.rounding;
      width = 420;
      padding = toString windowPadding;
      outer-margin = windowGaps;
      max-icon-size = 32;
      default-timeout = 5000;
      max-history = 100;

      "urgency=low".default-timeout = 3000;

      "urgency=critical" = {
        default-timeout = 0;
        layer = "overlay";
        border-color = theme.palette.alert.hex;
      };

      "mode=do-not-disturb".invisible = 1;
    };
  };
}
