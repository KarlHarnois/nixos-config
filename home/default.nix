{
  pkgs,
  knave,
  kogworks,
  rmap,
  ...
}:

{
  home.packages = [
    pkgs.awscli2
    pkgs.bluetui
    pkgs.brightnessctl
    pkgs.cargo
    pkgs.cliamp
    pkgs.gimp
    pkgs.impala
    pkgs.jq
    knave
    kogworks
    pkgs.playerctl
    pkgs.python3
    rmap
    pkgs.rustc
    pkgs.unzip
  ];

  imports = [
    ./artcraft-apps.nix
    ./bash.nix
    ./bat.nix
    ./btop.nix
    ./cameractrls.nix
    ./chromium.nix
    ./claude-code.nix
    ./clipboard.nix
    ./direnv.nix
    ./epics
    ./fastfetch.nix
    ./firefox.nix
    ./fonts.nix
    ./fsel.nix
    ./git.nix
    ./gnome-keyring.nix
    ./hyprland
    ./knave-mail.nix
    ./lazydocker.nix
    ./mako.nix
    ./nvim
    ./ghostty.nix
    ./gtk.nix
    ./opencode.nix
    ./power-menu
    ./qutebrowser
    ./readline.nix
    ./ringleader
    ./screen-recording.nix
    ./screenshot.nix
    ./share-picker.nix
    ./ssh.nix
    ./starship
    ./swayimg.nix
    ./tabiew.nix
    ./text-extraction.nix
    ./todo
    ./voxtype
    ./wallpaper.nix
    ./waybar
    ./wiremix.nix
    ./xdg.nix
    ./yazi.nix
    ./zoxide.nix
  ];

  designSystem.enable = true;

  home.stateVersion = "26.05";
}
