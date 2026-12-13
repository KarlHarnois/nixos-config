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

  loginPicker = pkgs.writeShellApplication {
    name = "login-picker";

    runtimeInputs = [ pkgs.fzf ];

    text = ''
      fzf --color=${colors} --header=Logins --layout=reverse --cycle <"$1" >"$2"
    '';
  };

  passwordFill = pkgs.writeShellApplication {
    name = "1password-fill";

    runtimeInputs = [
      loginPicker
      pkgs.ghostty
      pkgs.jq
      pkgs.wl-clipboard
    ];

    runtimeEnv.FILL_SCRIPT = ./1password-fill.js;

    text = builtins.readFile ./1password-fill.sh;
  };
in
{
  programs.qutebrowser.keyBindings.normal.",p" = "spawn --userscript 1password-fill";

  xdg.configFile."qutebrowser/userscripts/1password-fill".source = lib.getExe passwordFill;
}
