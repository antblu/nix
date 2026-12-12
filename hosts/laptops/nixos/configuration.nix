{ ... }:

{
  imports = [
    ./hardware
    ../../../modules/networking.nix
    ../../../modules/plasma.nix
    ../../../modules/packages.nix
    ../../../modules/users.nix
    ../../../modules/gitops.nix
  ];

  networking.hostName = "nixos";

  time.timeZone = "America/Denver";
  i18n.defaultLocale = "en_US.UTF-8";

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "26.11";
}
