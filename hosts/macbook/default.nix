{ lib, username, ... }:

{
  imports = [
    ../requires-swap.nix
    ./installed-layout.nix
    ./monitors.nix
  ];

  networking = {
    hostName = "macbook";
    # The shared config manages Wi-Fi with standalone iwd, which would fight Aurora's NetworkManager for the radio.
    networkmanager.enable = lib.mkForce false;
  };

  aurora = {
    desktop = "minimal";
    update.flake = "/home/${username}/Projects/Personal/nixos-config#macbook";
  };

  # Deep sleep resets the J604, while s2idle works.
  systemd.sleep.settings.Sleep.MemorySleepMode = "s2idle";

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
