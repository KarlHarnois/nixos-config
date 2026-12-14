{
  imports = [
    ./disk.nix
    ./tailscale-ssh.nix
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
    extraModprobeConfig = ''
      options rtw89_core disable_ps_mode=y
      options rtw89_pci disable_aspm_l1=y disable_aspm_l1ss=y
    '';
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
