{ ... }:

let
  # Use v4l2-ctl --list-devices to identify the IR capture device.
  irCamera = "video2";
in
{
  services.howdy = {
    enable = true;
    settings.video.device_path = "/dev/${irCamera}";
  };

  services.linux-enable-ir-emitter = {
    enable = true;
    device = irCamera;
  };

  security.pam.howdy.enable = false;
}
