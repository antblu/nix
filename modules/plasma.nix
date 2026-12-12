{ config, lib, pkgs, ... }:

{
  services.desktopManager.plasma6.enable = true;
  services.displayManager.plasma-login-manager.enable = true;
  programs.steam.enable = true;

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

  environment.etc."xdg/autostart/tailscale-systray.desktop" = lib.mkIf config.services.tailscale.enable {
    text = ''
      [Desktop Entry]
      Type=Application
      Name=Tailscale
      OnlyShowIn=KDE;
      Exec=${lib.getExe config.services.tailscale.package} systray
    '';
  };

  services.xserver.xkb.layout = "us";

  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  services.printing.enable = true;
}
