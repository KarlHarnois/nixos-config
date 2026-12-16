{ lib, ... }:

let
  formatsHighlightedAsCode = [
    "cmdline"
    "search_down"
    "search_up"
    "filter"
    "lua"
    "calculator"
  ];
in
{
  programs.nixvim.plugins.noice = {
    enable = true;

    settings = {
      presets = {
        bottom_search = true;
        command_palette = true;
        long_message_to_split = true;
      };

      messages.view_search.__raw = "false";

      cmdline.format = lib.genAttrs formatsHighlightedAsCode (_: {
        lang = false;
      });
    };
  };
}
