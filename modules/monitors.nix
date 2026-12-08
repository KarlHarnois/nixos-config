{ lib, ... }:

{
  options.monitors.asusPa32qcv.resolution = lib.mkOption {
    type = lib.types.enum [
      "6k"
      "4k"
    ];
    default = "6k";
    description = "Resolution the host drives the ASUS PA32QCV at. Both keep the same 2560x1440 desktop.";
  };
}
