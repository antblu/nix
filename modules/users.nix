{ pkgs, ... }:

{
  users.users.antblu = {
    isNormalUser = true;

    extraGroups = [
      "wheel"
      "networkmanager"
    ];

    shell = pkgs.bash;
  };

  security.sudo.wheelNeedsPassword = true;
}
