{
  home = {
    username = "arx";
    homeDirectory = "/home/arx";
    stateVersion = "26.05";
  };

  imports = [
    ./hypr
    ./nvim
    ./pkgs
    ./btop.nix
    ./fastfetch.nix
    ./fish.nix
    ./foot.nix
    ./gh.nix
    ./mako.nix
    ./mpv.nix
    ./rofi.nix
    ./themes.nix
  ];

  services = {
    syncthing = {
      enable = true;
    };
  };

  programs.home-manager.enable = true;
}
