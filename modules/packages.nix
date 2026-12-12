{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Desktop
    chromium

    # Utilities
    curl
    wget
    git
    nano
    vim
    fastfetch
    htop
    tree
    unzip
    jq

    # Hardware diagnostics
    pciutils
    usbutils
    v4l-utils

    # Infrastructure
    kubectl
    kubernetes-helm
    terraform
    ansible
  ];
}

