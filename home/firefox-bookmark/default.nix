{ config, pkgs, ... }:

let
  firefoxBookmark = pkgs.writeShellApplication {
    name = "firefox-bookmark";

    runtimeInputs = [
      pkgs.libnotify
      pkgs.sqlite
    ];

    text = ''
      FIREFOX_PROFILES_PATH="${config.programs.firefox.profilesPath}"
    ''
    + builtins.readFile ./firefox-bookmark.sh;
  };
in
{
  home.packages = [ firefoxBookmark ];
}
