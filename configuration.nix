{ pkgs, ... }:

let
  # Use v4l2-ctl --list-devices to find the IR capture device, then set its basename here.
  irCamera = "video2"; # For example, "video2".
in
{
  # Generate this file on the target machine with nixos-generate-config.
  imports = [ ./hardware-configuration.nix ];

  # Boot settings for a UEFI system.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  time.timeZone = "America/Denver";
  i18n.defaultLocale = "en_US.UTF-8";

  services.desktopManager.plasma6.enable = true;
  services.displayManager.plasma-login-manager.enable = true;

  # Let KDE find the application menu even when XDG_MENU_PREFIX is unset.
  environment.etc."xdg/menus/applications.menu".source =
    "${pkgs.kdePackages.plasma-workspace}/etc/xdg/menus/plasma-applications.menu";

  xdg.mime.defaultApplications = {
    "text/html" = "chromium-browser.desktop";
    "x-scheme-handler/http" = "chromium-browser.desktop";
    "x-scheme-handler/https" = "chromium-browser.desktop";
  };

  services.howdy = {
    enable = true;
    settings.video.device_path = "/dev/${irCamera}";
  };
  services.linux-enable-ir-emitter = {
    enable = true;
    device = irCamera;
  };

  # Use face recognition for Plasma screen unlock and keep password fallback.
  security.pam.howdy.enable = false;
  security.pam.services.kde.howdy = {
    enable = true;
    control = "sufficient";
  };

  users.users.antblu = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
  };

  environment.systemPackages = with pkgs; [
    chromium
    curl
    git
    nano
    v4l-utils
  ];

  # For a new 26.11 install. Keep the original value on existing systems.
  system.stateVersion = "26.11";
}
