{ pkgs, ringleader, ... }:

let
  ringleaderInSlice = pkgs.writeShellApplication {
    name = "ringleader";
    text = ''
      exec systemd-run --user --scope --quiet --slice=ringleader.slice ${ringleader}/bin/ringleader "$@"
    '';
  };
in
{
  imports = [
    ./agents.nix
    ./theme.nix
  ];

  home.packages = [ ringleaderInSlice ];
}
