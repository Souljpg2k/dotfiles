{ pkgs, ... }:
{
  home.packages = with pkgs; [
    discord
    loupe
    obsidian

    nautilus
    yazi

    nil
    nixd
    nixfmt
    statix

    prettier
    ruff
    stylua
    shfmt

    fzf
    psmisc
    ripgrep
    tree

    ffmpeg
    ffmpegthumbnailer
    obs-studio
    playerctl
    pwvucontrol
    yt-dlp

    quickshell
    qt6.qtdeclarative

    cliphist
    libnotify
    wl-clipboard

    gnutar
    unrar
    unzip
    zip

    gh

    bun
    nodejs

    go
    gopls

    clang-tools
    gcc
    gnumake
    cmake
    ninja
    pkg-config

    python3
    basedpyright

    rustc
    rustfmt
    rust-analyzer
    cargo

    typescript
    typescript-language-server
    emmet-language-server
    lua-language-server
    bash-language-server
  ];
}
