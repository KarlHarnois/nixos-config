{ pkgs, ... }:

let
  widevineSupported = pkgs.stdenv.hostPlatform.isx86_64;
  qutebrowserWithDrm = pkgs.qutebrowser.override { enableWideVine = widevineSupported; };
in
{
  programs.qutebrowser.package = qutebrowserWithDrm.overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [ ./qt-6.11-redirect-script-injection.patch ];
  });
}
