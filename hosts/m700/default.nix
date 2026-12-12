{
  imports = [
    ./disk.nix
  ];

  networking = {
    hostName = "m700";
    interfaces.eno1.useDHCP = true;
  };

  swapDevices = [
    {
      device = "/swapfile";
      size = 8192;
    }
  ];

  nix.settings.max-jobs = 1;

  boot.kernelModules = [ "kvm-intel" ];

  monitors.asusPa32qcv.resolution = "4k";

  programs.ringleader = {
    memoryHigh = "4G";
    desktopMemoryLow = "2G";
  };

  virtualisation.windows-vm = {
    memory = "4G";
    cores = 2;
    diskSize = "64G";
  };

  system.stateVersion = "26.05";
}
