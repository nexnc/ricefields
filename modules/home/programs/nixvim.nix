{ config, pkgs, ... }: 


{
  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    nixpkgs.source = pkgs.path;

    clipboard = {
      register = "unnamedplus";
      providers.wl-copy.enable = true;
    };

    opts = {
      number = true;
      relativenumber = true;
      shiftwidth = 2;
      expandtab = true;
      termguicolors = true;
      foldlevel = 99;
      foldlevelstart = 99;
      ignorecase = true;
      smartcase = true;
      scrolloff = 8;
      signcolumn = "yes";
      updatetime = 250;
      undofile = true;
      splitright = true;
      splitbelow = true;
    };

    globals = {
      mapleader = " ";
      clipboard = {
        name = "wl-clipboard";
        copy = {
          "+" = "${pkgs.wl-clipboard}/bin/wl-copy";
          "*" = "${pkgs.wl-clipboard}/bin/wl-copy --primary";
        };
        paste = {
          "+" = "${pkgs.wl-clipboard}/bin/wl-paste --no-newline";
          "*" = "${pkgs.wl-clipboard}/bin/wl-paste --primary --no-newline";
        };
        cache_enabled = 0;
      };
    };

    plugins = {
      lualine.enable = true;
      web-devicons.enable = true;
      nvim-tree.enable = true;
      which-key.enable = true;
      gitsigns.enable = true;
      nvim-autopairs.enable = true;
      comment.enable = true;
      vim-surround.enable = true;
      telescope.enable = true;
      
      treesitter = {
        enable = true;
        settings = {
          highlight.enable = true;
          indent.enable = true;
        };
      };

      lsp = {
        enable = true;
        servers = {
          pyright.enable = true;
          rust_analyzer = {
            enable = true;
            installCargo = true;
            installRustc = true;
          };
          nil_ls.enable = true;
        };
      };
    };
  };
}
