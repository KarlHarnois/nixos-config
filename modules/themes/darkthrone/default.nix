{ pkgs, ... }:

let
  blackMetalRepo = {
    owner = "metalelf0";
    repo = "black-metal-theme-neovim";
    rev = "6d0207871387077f40d5396ab1ae90520e688d36";
    hash = "sha256-sRbXxekmQuL412AJKrSkI1EdcuYQkKm1qfcIyMNhLBA=";
  };

  palette = {
    accent = "8a8a8d";
    foreground = "c1c1c1";
    background = "121212";
    surface = "1e1e1e";
    surfaceLight = "333333";
    separator = "505050";
    alert = "a7534e";
  };

  accentForeground = palette.background;
in
{
  theme = {
    font = "IosevkaTerm Nerd Font Mono";

    fontPackage = pkgs.nerd-fonts.iosevka-term;

    sansFont = {
      family = "Iosevka Aile";
      package = pkgs.iosevka-bin.override { variant = "Aile"; };
    };

    animations = false;

    wallpaper = ../wallpapers/matte-black-gradient.jpg;

    inherit palette;

    apps = {
      btop = ./btop.theme;

      gtk = {
        inherit (palette) accent;
        inherit accentForeground;
      };

      ghostty = {
        theme = {
          repo = blackMetalRepo;
          themeFile = "extras/ghostty/darkthrone.lua";
        };
        palette = [
          "1=#a7534e"
          "9=#a7534e"
          "2=#719760"
          "10=#719760"
        ];
      };

      qutebrowser.selectedTab = "000000";

      ringleader = {
        success = "719760";
        warning = "888888";
        merged = "5f8787";
      };

      voxtype = {
        meterLow = "c1c1c1";
        meterMid = "888888";
        meterHigh = "5f8787";
      };

      neovim = {
        plugin = pkgs.fetchFromGitHub blackMetalRepo;

        transparentBackground = true;

        setup = ''
          require("black-metal").setup({
            theme = "darkthrone",
            transparent = true,
          })
          require("black-metal").load()
        '';
      };
    };
  };
}
