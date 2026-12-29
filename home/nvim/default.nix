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
      github-nvim-theme
      nvim-autopairs
      nvim-ts-autotag
      lualine-nvim
      nvim-web-devicons
      nvim-highlight-colors
      nvim-lspconfig
      blink-cmp
      gitsigns-nvim
      conform-nvim
      vim-lastplace
      nvim-treesitter
      (nvim-treesitter.withPlugins (
        p: with p; [
          bash
          c
          go
          python
          rust
          nix
          lua
          html
          css
          astro
          javascript
          typescript
        ]
      ))
    ];
    extraPackages = with pkgs; [  
      nixd
      nixfmt
      statix
      clang-tools
      go
      gopls
      python3
      basedpyright
      rustc
      rust-analyzer
      cargo
      typescript
      typescript-language-server
      emmet-language-server
      astro-language-server
      lua-language-server
      bash-language-server
    ];
  };
  xdg.configFile = {
    "nvim/init.lua".source = config.lib.file.mkOutOfStoreSymlink "${nvim}/init.lua";
  };
}
