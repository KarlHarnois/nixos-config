{ pkgs, ... }:

let
  vimium = "dbepggeogbaibhgnhhndojpepiihcmeb";
in
{
  programs.chromium = {
    enable = true;
    package = pkgs.chromium.override { enableWideVine = true; };
    extensions = [ { id = vimium; } ];
  };
}
