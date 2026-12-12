{ ... }:

{
  system.autoUpgrade = {
    enable = true;

    flake = "tarball+https://github.com/antblu/nix/archive/refs/heads/main.tar.gz#nixos";

    upgrade = false;
    flags = [ "--no-update-lock-file" ];

    dates = "*:0/15";
    randomizedDelaySec = "0";
    persistent = true;

    operation = "switch";
    allowReboot = false;
  };
}
