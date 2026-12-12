{ lib, pkgs, ... }:

{
  imports = [
    ./hosts/laptops/nixos/hardware/hardware-configuration.nix
    ./hosts/laptops/nixos/hardware/ir-camera.nix
  ];

  # Boot settings for a UEFI system.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  time.timeZone = "America/Denver";
  i18n.defaultLocale = "en_US.UTF-8";

  services.desktopManager.plasma6.enable = true;
  services.displayManager.plasma-login-manager.enable = true;
  programs.steam.enable = true;

  # Let KDE find the application menu even when XDG_MENU_PREFIX is unset.
  environment.etc."xdg/menus/applications.menu".source =
    "${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";

  xdg.mime.defaultApplications = {
    "text/html" = "firefox.desktop";
    "x-scheme-handler/http" = "firefox.desktop";
    "x-scheme-handler/https" = "firefox.desktop";
  };

  # Use password authentication for Plasma unlock while troubleshooting Howdy.
  security.pam.services.kde.howdy.enable = false;

  users.users.antblu = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
  };

  nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
    "antigravity-ide"
    "obsidian"
    "spotify"
    "steam"
    "steam-unwrapped"
    "vscode"
  ];

  environment.systemPackages = with pkgs; [
    antigravity-ide
    firefox
    codex
    curl
    git
    nano
    nextcloud-talk-desktop
    obsidian
    spotify
    v4l-utils
    vscode
  ];

  # For a new 26.11 install. Keep the original value on existing systems.
  system.stateVersion = "26.11";
}
