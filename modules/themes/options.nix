{ config, lib, ... }:

let
  mkColor = lib.mkOption {
    type = lib.types.strMatching "[0-9a-f]{6}";
    description = "A 6-character lowercase hex color without a leading `#`.";
    apply = hex: {
      hex = "#${hex}";
      rgb = "rgb(${hex})";
      rgba = alpha: "rgba(${hex}${alpha})";
      hexAlpha = alpha: "#${hex}${alpha}";
    };
  };

  repoType = lib.types.submodule {
    options = {
      owner = lib.mkOption { type = lib.types.str; };
      repo = lib.mkOption { type = lib.types.str; };
      rev = lib.mkOption { type = lib.types.str; };
      hash = lib.mkOption { type = lib.types.str; };
    };
  };

  paletteType = lib.types.submodule {
    options = {
      accent = mkColor;
      foreground = mkColor;
      background = mkColor;
      surface = mkColor;
      surfaceLight = mkColor;
      separator = mkColor;
      alert = mkColor;
    };
  };

  appsType = lib.types.submodule {
    options = {
      btop = lib.mkOption {
        type = lib.types.path;
        description = "btop color theme file.";
      };

      ghostty = lib.mkOption {
        type = lib.types.submodule {
          options = {
            theme = lib.mkOption {
              type = lib.types.nullOr (
                lib.types.submodule {
                  options = {
                    repo = lib.mkOption {
                      type = repoType;
                      description = "Repository hosting the Ghostty theme.";
                    };
                    themeFile = lib.mkOption {
                      type = lib.types.str;
                      description = "Path of the theme file within the repository.";
                    };
                  };
                }
              );
              default = null;
              description = "Optional Ghostty theme file fetched from a repository.";
            };
            palette = lib.mkOption {
              type = lib.types.listOf lib.types.str;
              default = [ ];
              description = "ANSI palette overrides in Ghostty `N=COLOR` form, applied on top of the theme file.";
            };
            lineHeightPercent = lib.mkOption {
              type = lib.types.nullOr (lib.types.ints.between 100 200);
              default = null;
              description = "Line box height as a percentage of the font's natural line height, applied as Ghostty's `adjust-cell-height`. Null uses Ghostty's default.";
            };
          };
        };
      };

      gtk = lib.mkOption {
        type = lib.types.submodule {
          options = {
            accent = mkColor;
            accentForeground = mkColor;
          };
        };
      };

      git = lib.mkOption {
        type = lib.types.nullOr (
          lib.types.submodule {
            options = {
              added = mkColor;
              removed = mkColor;
            };
          }
        );
        default = null;
        description = "Colors of added and removed lines in git diffs. Null keeps the terminal's red and green.";
      };

      qutebrowser = lib.mkOption {
        type = lib.types.submodule {
          options = {
            selectedTab = mkColor;
          };
        };
      };

      ringleader = lib.mkOption {
        type = lib.types.submodule {
          options = {
            success = mkColor;
            warning = mkColor;
            merged = mkColor;
          };
        };
      };

      voxtype = lib.mkOption {
        type = lib.types.submodule {
          options = {
            meterLow = mkColor;
            meterMid = mkColor;
            meterHigh = mkColor;
          };
        };
      };

      neovim = lib.mkOption {
        type = lib.types.submodule {
          options = {
            plugin = lib.mkOption {
              type = lib.types.path;
              description = "Source of the colorscheme plugin.";
            };
            setup = lib.mkOption {
              type = lib.types.lines;
              description = "Lua configuring and loading the colorscheme.";
            };
            transparentBackground = lib.mkOption {
              type = lib.types.bool;
              default = false;
              description = "Clear Neovim's highlight backgrounds so it shows the terminal background.";
            };
          };
        };
      };
    };
  };
in
{
  options.theme = {
    font = lib.mkOption {
      type = lib.types.str;
      description = "Font family used throughout the desktop.";
    };

    fontPackage = lib.mkOption {
      type = lib.types.package;
      description = "Font package providing the family named by `font`.";
    };

    sansFont = lib.mkOption {
      type = lib.types.nullOr (
        lib.types.submodule {
          options = {
            family = lib.mkOption {
              type = lib.types.str;
              description = "Proportional font family used as the fontconfig sans-serif default.";
            };
            package = lib.mkOption {
              type = lib.types.package;
              description = "Font package providing `family`.";
            };
          };
        }
      );
      default = null;
      description = "Optional proportional companion to `font`. Null leaves the fontconfig defaults untouched.";
    };

    animations = lib.mkOption {
      type = lib.types.bool;
      description = "Whether Hyprland window animations are enabled.";
    };

    wallpaper = lib.mkOption {
      type = lib.types.path;
      description = "Wallpaper image.";
    };

    palette = lib.mkOption {
      type = paletteType;
      description = "Colors shared across themed applications.";
    };

    designSystemColors = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Keep the design system's own colors where it styles an app, instead of mapping them from `palette`.";
    };

    focusedBorder = mkColor // {
      description = "Border of the focused window. Defaults to the palette accent.";
    };

    apps = lib.mkOption {
      type = appsType;
      description = "Per-application theme data.";
    };
  };

  config.theme.focusedBorder = lib.mkDefault (lib.removePrefix "#" config.theme.palette.accent.hex);
}
