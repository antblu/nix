# NixOS configuration

- `hosts/laptops/nixos/` configures the current laptop, exposed as `#nixos` in the flake.
- `hosts/laptops/nixos/hardware/` holds its disk, kernel, Secure Boot, IR camera, Howdy, Bluetooth, and firmware settings.
- `hosts/desktops/` is where desktop PC configurations go when added. There are currently no desktop PC hosts.
- `modules/` holds reusable configuration. `modules/plasma.nix` configures the KDE Plasma desktop environment for either type of machine.

The root `configuration.nix` is the legacy standalone laptop configuration. The flake entry point is `hosts/laptops/nixos/configuration.nix`.
