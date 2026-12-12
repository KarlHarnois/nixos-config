{
  imports = [
    ./disk.nix
  ];

  networking.hostName = "desktop";

  swapDevices = [
    {
      device = "/swapfile";
      size = 16384;
    }
  ];

  nix.settings = {
    max-jobs = 4;
    cores = 6;
  };

  boot = {
    kernelModules = [ "kvm-amd" ];
    initrd.availableKernelModules = [ "thunderbolt" ];
  };

  services.hardware.bolt.enable = true;

  programs.ringleader = {
    memoryHigh = "48G";
    desktopMemoryLow = "12G";
  };

  virtualisation.windows-vm = {
    memory = "8G";
    cores = 4;
    diskSize = "64G";
  };

  system.stateVersion = "26.05";
}
