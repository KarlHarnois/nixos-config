{ lib, pkgs, ... }:

let
  artcraftAppImage =
    {
      pname,
      version,
      sha256,
      extraBwrapArgs ? [ ],
    }:
    let
      src = pkgs.fetchurl {
        url = "https://github.com/storytold/${pname}/releases/download/v${version}/${pname}-${version}-linux-x86_64.AppImage";
        inherit sha256;
      };
      contents = pkgs.appimageTools.extract { inherit pname version src; };
      appId = "ai.storyteller.${pname}";
    in
    pkgs.appimageTools.wrapType2 {
      inherit pname version src;
      inherit extraBwrapArgs;
      extraInstallCommands = ''
        install -Dm444 ${contents}/${appId}.desktop $out/share/applications/${appId}.desktop
        install -Dm444 ${contents}/${appId}.png $out/share/icons/hicolor/256x256/apps/${appId}.png
      '';
    };

  artcraftReleasesForThisPlatform = pkgs.stdenv.hostPlatform.isx86_64;
in
{
  home.packages = lib.optionals artcraftReleasesForThisPlatform (
    map artcraftAppImage [
      {
        pname = "photocraft";
        version = "0.24.6";
        sha256 = "997155e6c0eeec84b90011f5d2e409414d730b9e62dc17b203ffb18edcb899fa";
      }
      {
        pname = "vectorcraft";
        version = "0.25.3";
        sha256 = "de07b088d5645b5c79b7473f15841377c81ade4ae0186dc6c364a47cd9271744";
      }
      {
        pname = "designcraft";
        version = "0.22.0";
        sha256 = "f848d467e462c408dcab166d70f4c1b4a847cc0d2975e593441f03d752a7efa4";
        # DesignCraft defaults to XWayland for file drag-and-drop, which renders unscaled here.
        extraBwrapArgs = [ "--setenv DESIGNCRAFT_WAYLAND 1" ];
      }
      {
        pname = "gridcraft";
        version = "0.20.0";
        sha256 = "1dbbf8f11a7a3af6dff2b7d094107a26e2ff2a5014d5fb9a9553707c0f1d2235";
      }
    ]
  );
}
