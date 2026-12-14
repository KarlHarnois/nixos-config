{ lib, pkgs, ... }:

{
  imports = [
    ./container.nix
    ./session.nix
    ./sizing.nix
  ];

  options.virtualisation.windows-vm.enable = lib.mkOption {
    type = lib.types.bool;
    default = pkgs.stdenv.hostPlatform.isx86_64;
    defaultText = lib.literalExpression "pkgs.stdenv.hostPlatform.isx86_64";
    description = "Whether to run the Windows VM, whose container image needs an x86_64 host with KVM.";
  };
}
