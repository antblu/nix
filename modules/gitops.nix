{ ... }:

{
  system.autoUpgrade = {
    enable = true;

    flake = "github:antblu/nix/main#nixos";

    upgrade = false;

    flags = [
      "--no-update-lock-file"
    ];

    dates = "*:0/15";
    randomizedDelaySec = "0";
    persistent = true;

    operation = "switch";
    allowReboot = false;
  };
}
