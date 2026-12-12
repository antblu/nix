{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # Desktop applications
    firefox
    google-chrome
    nextcloud-talk-desktop
    obsidian
    proton-vpn
    spotify
    steam

    # Development and AI
    vscode
    codex
    chatgpt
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
