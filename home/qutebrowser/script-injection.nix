{ pkgs, ... }:

{
  programs.qutebrowser.package = pkgs.qutebrowser.overrideAttrs (old: {
    patches = (old.patches or [ ]) ++ [ ./qt-6.11-redirect-script-injection.patch ];
  });
}
