let
  spaceItem = "21px";
in
{
  programs.waybar = {
    settings.mainBar."group/indicators" = {
      orientation = "inherit";
      modules = [
        "custom/voxtype"
        "custom/screen-recording"
      ];
    };

    style = ''
      box#indicators label {
        padding: 0;
        margin-right: ${spaceItem};
        background: @component_bar_style_borderless_marker;
        color: @component_bar_style_borderless_marker_text;
        box-shadow: inset 0 -1px @component_bar_style_borderless_marker_text;
      }
    '';
  };
}
