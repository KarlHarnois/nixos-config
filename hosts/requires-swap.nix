{ config, ... }:

{
  assertions = [
    {
      assertion = config.swapDevices != [ ];
      message = "bare-metal hosts must set `swapDevices`: zram has no overflow of its own";
    }
  ];
}
