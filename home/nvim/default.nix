{ pkgs, config, ... }:
let
  nvim = "${config.home.homeDirectory}/dotfiles/home/nvim";
in
{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    plugins = with pkgs.vimPlugins; [
      tokyonight-nvim
      nvim-autopairs
      lualine-nvim
      nvim-highlight-colors
      nvim-lspconfig
      nvim-web-devicons
      blink-cmp
      indent-blankline-nvim
      gitsigns-nvim
      conform-nvim
      bufferline-nvim
    ];
  };
  xdg.configFile = {
    "nvim/init.lua".source = config.lib.file.mkOutOfStoreSymlink "${nvim}/init.lua";
  };
}
