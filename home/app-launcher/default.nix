{
  lib,
  osConfig,
  pkgs,
  ...
}:

let
  colors = import ../fzf-colors.nix {
    inherit lib;
    inherit (osConfig) theme;
  };

  appLauncher = pkgs.writeShellApplication {
    name = "app-launcher";

    runtimeInputs = [
      pkgs.fzf
      pkgs.gawk
      osConfig.systemd.package
      pkgs.xdg-terminal-exec
    ];

    runtimeEnv.DESKTOP_ENTRY_FILTER = ./desktop-entry-filter.awk;

    text = ''
      export FZF_DEFAULT_OPTS="--color=${colors}"
    ''
    + builtins.readFile ./app-launcher.sh;
  };
in
{
  home.packages = [ appLauncher ];
}
