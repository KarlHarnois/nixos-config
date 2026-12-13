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

  powerMenu = pkgs.writeShellApplication {
    name = "power-menu";

    runtimeInputs = [ pkgs.fzf ];

    text = ''
      export FZF_DEFAULT_OPTS="--color=${colors}"
    ''
    + builtins.readFile ./power-menu.sh;
  };
in
{
  home.packages = [ powerMenu ];
}
