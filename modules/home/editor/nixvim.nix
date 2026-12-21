# ░▒▓ NIXVIM ▓▒░ ───────────────────────────────────────────────
# scope    USER
# concern  neovim, configured declaratively
# owns     programs.nixvim
# debug    nvim --headless +checkhealth +qa · :LspInfo
# ──────────────────────────────────────────────────────────────

{ inputs, pkgs, config, ... }:
{
  imports = [ inputs.nixvim.homeModules.nixvim ];

  stylix.targets.nixvim.transparentBackground = {
    main = true;
    signColumn = true;
  };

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

    globals.mapleader = " ";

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

      yazi = {
        enable = true;
        settings = {
          open_for_directories = true;
          floating_window_scaling_factor = 0.85;
          yazi_floating_window_border = "rounded";
        };
      };

      transparent = {
        enable = true;
        settings = {
          extra_groups = [
            "NormalFloat"
            "NvimTreeNormal"
            "TelescopeNormal"
            "TelescopeBorder"
          ];
        };
      };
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
      render-markdown = {
        enable = true;
        settings = {
          enabled = true;
          file_types = [ "markdown" ];
        };
      };
      telekasten = {
        enable = true;
        settings = {
          home = "${config.home.homeDirectory}/Cloud/Notes";
          dailies = "dailies";
          weeklies = "weeklies";
          templates = "templates";
          image_subdir = "assets";
          extension = ".md";
          auto_set_filetype = false;
          new_note_filename = "title";
          follow_creates_nonexisting = true;
          dailies_create_nonexisting = true;
        };
      };
    };
    keymaps = [
  { mode = "n"; key = "<leader>nf"; action = "<cmd>Telekasten find_notes<cr>"; options.desc = "Find notes"; }   
  { mode = "n"; key = "<leader>ng"; action = "<cmd>Telekasten search_notes<cr>"; options.desc = "Grep notes"; }
  { mode = "n"; key = "<leader>nd"; action = "<cmd>Telekasten goto_today<cr>"; options.desc = "Daily note"; }
  { mode = "n"; key = "<leader>nn"; action = "<cmd>Telekasten new_note<cr>"; options.desc = "New note"; }
  { mode = "n"; key = "<leader>nb"; action = "<cmd>Telekasten show_backlinks<cr>"; options.desc = "Show backlinks"; }
  { mode = "n"; key = "<leader>nl"; action = "<cmd>Telekasten insert_link<cr>"; options.desc = "Insert wikilink"; }
  # Yazi
  { mode = "n"; key = "<leader>nt"; action = "<cmd>Telekasten show_tags<cr>"; options.desc = "Show tags"; }
  { mode = [ "n" "v" ]; key = "<leader>-"; action = "<cmd>Yazi<cr>"; options.desc = "Open Yazi at current file"; }
  { mode = "n"; key = "<leader>cw"; action = "<cmd>Yazi cwd<cr>"; options.desc = "Open Yazi in cwd"; }
  { mode = "n"; key = "<leader>yr"; action = "<cmd>Yazi toggle<cr>"; options.desc = "Resume last Yazi session"; }
];
  };
}
