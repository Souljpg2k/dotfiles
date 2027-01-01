{ pkgs, config, ... }:
let
  hyprlua = "${config.home.homeDirectory}/dotfiles/home/hypr";
in
{
  imports = [
    ./hypridle.nix
    ./hyprlock.nix
    ./hyprsunset.nix
  ];

  services = {
    hyprpolkitagent.enable = true;
    hyprpaper = {
      enable = true;
      settings = {
        splash = false;
        wallpaper = [
          {
            monitor = "";
            fit_mode = "cover";
            path = "~/Pictures/Wallpapers/arknights.png";
          }
        ];
      };
    };
  };

  home.packages = with pkgs; [
    hyprpicker
    hyprshot
    hyprshutdown
    hyprtoolkit
    hyprutils
  ];

  xdg.configFile = {
    "hypr/hyprland.lua".source = config.lib.file.mkOutOfStoreSymlink "${hyprlua}/hyprland.lua";
    "hypr/hyprland".source = config.lib.file.mkOutOfStoreSymlink "${hyprlua}/hyprland";
  };
}
