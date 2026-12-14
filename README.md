# nixos-config

Karl's NixOS configurations.

## Usage

```sh
make vm        # build and launch the VM, keeping its disk
make fresh-vm  # same, from a clean disk
```


## MacBook

The `macbook` host is a MacBook Pro 14" M4 (2024, board J604) with 16 GB of RAM. It runs [nixos-aurora](https://github.com/aurora-silicon/nixos-aurora) on its `channel-testing` branch, because upstream Asahi has no M4 installer.

### Install

1. In macOS, turn off Time Machine local snapshots so the installer can shrink the macOS volume:

   ```sh
   sudo tmutil disable
   sudo tmutil deletelocalsnapshots /
   ```

   If `tmutil listlocalsnapshots /` still lists a snapshot, restart macOS and run both commands again.

2. Download the installer from the [Aurora installer releases](https://github.com/aurora-silicon/aurora-installer/releases) and run it from macOS.

3. In the installer, choose Aurora NixOS with the minimal profile. The filesystem identities in `hosts/macbook/installed-layout.nix` come from the minimal image.

4. Restart into Aurora NixOS. The macOS 27 boot picker can hide installs that boot through m1n1, according to one upstream Asahi report. A J604 report on macOS 27.2 saw no problem. If the boot picker does not list Aurora, check the [Aurora installer issues](https://github.com/aurora-silicon/aurora-installer/issues) for macOS 27 reports before you reinstall.

5. In the first-boot wizard, name the owner account `karl`. The home-manager configuration belongs to that user.

6. Clone this repository to `~/Projects/Personal/nixos-config`, where `aurora-update` looks for the flake:

   ```sh
   nix shell nixpkgs#git --command git clone https://github.com/KarlHarnois/nixos-config.git ~/Projects/Personal/nixos-config
   ```

7. Compare `aurora.imageLayout` in `/etc/nixos/machine.nix` with `hosts/macbook/installed-layout.nix`. If the values differ, copy them from `/etc/nixos/machine.nix` into `hosts/macbook/installed-layout.nix` before you switch. Aurora unlocks the encrypted root and finds `/boot` through these values.

8. Switch to this flake:

   ```sh
   sudo nixos-rebuild switch --flake ~/Projects/Personal/nixos-config#macbook
   ```

   Expect the first switch to build the personal packages and the design system on the Mac. The Aurora hardware packages come from Aurora's signed cache. If the build fails, the running system stays as it was: fix the cause and run the command again.

9. Restart, then connect to Wi-Fi with `impala`. This flake replaces Aurora's NetworkManager with iwd, so Wi-Fi networks saved before the switch do not carry over.

If the new generation does not boot, choose the previous generation in the GRUB menu.

### Update

Run `sudo aurora-update` to move the `aurora` input to the newest `channel-testing` commit and switch. `aurora-update` refuses a commit that is not on nixos-aurora's `main` branch.

### Known J604 issues

- Deep sleep resets the Mac. The host suspends with s2idle, which works.
- Kernels without commit `0fb26972a7d6` pin about 625 MiB per GPU client, which freezes a 16 GB J604 ([aurora-silicon/linux#1943](https://github.com/aurora-silicon/linux/issues/1943)). Never roll the `aurora` input back to a kernel older than that fix. The locked kernel, `844781f1`, has the fix.
- USB4 and Thunderbolt are off in the device tree.
- The Apple Neural Engine is off in the device tree.
