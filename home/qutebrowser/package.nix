{ pkgs, ... }:

let
  qutebrowserWithDrm = pkgs.qutebrowser.override { enableWideVine = true; };
in
{
  programs.qutebrowser.package = qutebrowserWithDrm.overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [ ./qt-6.11-redirect-script-injection.patch ];
  });
}
