{ config, lib, pkgs, ... }:

{
  boot.loader.efi.canTouchEfiVariables = lib.mkForce false;

  system.build.installBootLoader = lib.mkForce (
    pkgs.writeShellScript "install-shim-bootloader" ''
      set -euo pipefail

      export PATH=${lib.makeBinPath [
        pkgs.coreutils
        pkgs.util-linux
        pkgs.sbsigntool
      ]}:$PATH

      ESP=/boot
      SHIM=/var/lib/secureboot-shim

      mountpoint -q "$ESP"

      test -s "$SHIM/shimx64.efi"
      test -s "$SHIM/mmx64.efi"

      restore_shim() {
        install -m 0644 "$SHIM/mmx64.efi" \
          "$ESP/EFI/BOOT/mmx64.efi"

        install -m 0644 "$SHIM/shimx64.efi" \
          "$ESP/EFI/BOOT/BOOTX64.EFI"

        sync
      }

      trap restore_shim EXIT

      # Run the original Lanzaboote installer.
      ${config.boot.loader.external.installHook} "$@"

      # Verify the newly signed systemd-boot.
      sbverify \
        --cert /var/lib/sbctl/keys/db/db.pem \
        "$ESP/EFI/systemd/systemd-bootx64.efi"

      # Install systemd-boot as Shim's second stage.
      install -m 0644 \
        "$ESP/EFI/systemd/systemd-bootx64.efi" \
        "$ESP/EFI/BOOT/grubx64.efi"

      restore_shim
      trap - EXIT
    ''
  );
}
