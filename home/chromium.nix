{ pkgs, ... }:

let
  vimium = "dbepggeogbaibhgnhhndojpepiihcmeb";
  chromiumWithWidevineIsPrebuilt = pkgs.stdenv.hostPlatform.isx86_64;
in
{
  programs.chromium = {
    enable = true;
    package = pkgs.chromium.override { enableWideVine = chromiumWithWidevineIsPrebuilt; };
    extensions = [ { id = vimium; } ];
  };
}
