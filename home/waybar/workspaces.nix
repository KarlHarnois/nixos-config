{ lib, ... }:

let
  numberedWorkspaces = map toString (lib.range 1 9);
  numberedWorkspaceIcons = lib.genAttrs numberedWorkspaces lib.id;
  persistentWorkspaces = lib.genAttrs (map toString (lib.range 1 5)) (_: [ ]);
in
{
  programs.waybar.settings.mainBar."hyprland/workspaces" = {
    format = "{icon}";
    format-icons = numberedWorkspaceIcons // {
      "10" = "0";
    };
    on-click = "activate";
    all-outputs = true;
    persistent-workspaces = persistentWorkspaces;
  };
}
