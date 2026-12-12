{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./boot.nix
    ./shim.nix
    ./ir-camera.nix
    ./howdy-login.nix
  ];

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  services.fwupd.enable = true;
}
