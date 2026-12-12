{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Desktop applications
    firefox
    google-chrome
    obsidian
    spotify

    # Development and AI
    vscode
    codex
    antigravity-ide
    antigravity-hub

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
