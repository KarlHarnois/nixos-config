# nixos-config

Karl's NixOS configurations.

## Usage

```sh
make vm        # build and launch the VM, keeping its disk
make fresh-vm  # same, from a clean disk
```

## MacBook

In macOS, turn off Time Machine snapshots, then install Aurora NixOS (minimal) with the [Aurora installer](https://github.com/aurora-silicon/aurora-installer/releases), naming the user `karl`:

```sh
sudo tmutil disable
sudo tmutil deletelocalsnapshots /
```

From Aurora, clone this repo to `~/Projects/Personal/nixos-config` and switch:

```sh
sudo nixos-rebuild switch --flake .#macbook
```

On the J604, deep sleep resets the Mac (the host uses s2idle), and USB4, Thunderbolt and the Neural Engine are off. The macOS 27 boot picker might hide Aurora.
