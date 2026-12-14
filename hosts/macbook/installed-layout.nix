let
  compressedSubvolume = subvolume: {
    device = "/dev/disk/by-label/AURORA_ROOT";
    fsType = "btrfs";
    options = [
      "subvol=${subvolume}"
      "compress=zstd:1"
    ];
  };
in
{
  fileSystems = {
    "/" = compressedSubvolume "root";
    "/home" = compressedSubvolume "home";

    "/boot" = {
      device = "/dev/disk/by-label/AURORA_BOOT";
      fsType = "ext4";
    };

    "/boot/efi" = {
      device = "/dev/disk/by-label/AURORA_EFI";
      fsType = "vfat";
    };
  };

  boot.loader.efi.efiSysMountPoint = "/boot/efi";

  # Copied from `aurora.imageLayout` in the installer's /etc/nixos/machine.nix.
  # Aurora's initrd unlocks the LUKS root and hardens GRUB only when it is set.
  aurora.imageLayout = {
    rootUUID = "3e38403c-c023-5cd8-ad8a-2b5201ea9a1e";
    bootUUID = "8fa8c04c-7c24-55db-bbf5-5b077e43a6a5";
    efiUUID = "1F0F-7CA6";
  };
}
