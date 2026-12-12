{ config, pkgs, ... }:

let
  irCamera = "video2";
in
{
  services.desktopManager.plasma6.enable = true;
  services.displayManager.plasma-login-manager.enable = true;

  xdg.mime.defaultApplications = {
    "text/html" = "firefox.desktop";
    "application/xhtml+xml" = "firefox.desktop";
    "x-scheme-handler/http" = "firefox.desktop";
    "x-scheme-handler/https" = "firefox.desktop";
  };

  # Apply Breeze Dark at Plasma login, including for existing profiles.
  environment.etc."xdg/autostart/plasma-breeze-dark.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=Breeze Dark
    OnlyShowIn=KDE;
    Exec=${pkgs.kdePackages.plasma-workspace}/bin/plasma-apply-colorscheme BreezeDark
  '';

  services.howdy = {
    enable = true;
    settings.video.device_path = "/dev/${irCamera}";
  };

  services.linux-enable-ir-emitter = {
    enable = true;
    device = irCamera;
  };

  # Plasma Login Manager defines a custom PAM stack with a password fallback.
  security.pam.howdy.enable = false;
  security.pam.services.plasmalogin.rules.auth.howdy = {
    order = config.security.pam.services.plasmalogin.rules.auth.login.order - 10;
    control = "sufficient";
    modulePath = "${config.services.howdy.package}/lib/security/pam_howdy.so";
  };

  services.xserver.xkb.layout = "us";

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  services.fwupd.enable = true;

  services.printing.enable = true;
}
