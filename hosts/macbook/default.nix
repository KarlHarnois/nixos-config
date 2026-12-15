{ username, ... }:

let
  onlySleepModeThatWakesTheJ604 = "s2idle";
in
{
  imports = [
    ../requires-swap.nix
    ./installed-layout.nix
    ./iwd-instead-of-networkmanager.nix
    ./monitors.nix
    ./waybar.nix
  ];

  networking.hostName = "macbook";

  aurora = {
    desktop = "minimal";
    update.flake = "/home/${username}/Projects/Personal/nixos-config#macbook";
  };

  systemd.sleep.settings.Sleep.MemorySleepMode = onlySleepModeThatWakesTheJ604;

  swapDevices = [
    {
      device = "/swapfile";
      size = 16384;
    }
  ];

  nix.settings = {
    max-jobs = 4;
    cores = 4;
  };

  programs.ringleader = {
    memoryHigh = "11G";
    desktopMemoryLow = "4G";
  };

  system.stateVersion = "26.05";
}
