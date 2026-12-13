{ pkgs, rmap, ... }:

let
  epics = pkgs.writeShellApplication {
    name = "epics";

    runtimeInputs = [
      pkgs.coreutils
      pkgs.jq
      pkgs.tabiew
      rmap
    ];

    runtimeEnv.EPIC_PROGRESS_FILTER = ./epic-progress.jq;

    text = builtins.readFile ./epics.sh;
  };
in
{
  home.packages = [ epics ];
}
