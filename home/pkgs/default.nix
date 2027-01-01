{ pkgs, ... }:
{
  home.packages = with pkgs; [
    quickshell
    qt6.qtdeclarative

    discord
    obsidian

    kdePackages.dolphin
    yazi

    fzf
    psmisc
    ripgrep
    fd
    tree

    ffmpeg
    ffmpegthumbnailer
    obs-studio
    playerctl
    pwvucontrol
    yt-dlp

    cliphist
    libnotify
    wl-clipboard

    gnutar
    unrar
    unzip
    zip

    bun
    gcc
    cmake
    ninja
    pkg-config
    python3
    rustc
    go
  ];
}
