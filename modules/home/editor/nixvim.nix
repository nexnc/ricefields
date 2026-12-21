# ░▒▓ NIXVIM ▓▒░ ───────────────────────────────────────────────
# scope    USER
# concern  neovim, configured declaratively
# owns     programs.nixvim
# debug    nvim --headless +checkhealth +qa · :checkhealth vim.lsp
# ──────────────────────────────────────────────────────────────

{
  inputs,
  pkgs,
  config,
  ...
}:
{
  imports = [ inputs.nixvim.homeModules.nixvim ];

  stylix.targets.nixvim.transparentBackground = {
    main = true;
    signColumn = true;
  };

  xdg.configFile."clangd/config.yaml".text = ''
    CompileFlags:
      Add:
        - -isystem
        - ${pkgs.gcc.cc}/include/c++/${pkgs.gcc.cc.version}
        - -isystem
        - ${pkgs.gcc.cc}/include/c++/${pkgs.gcc.cc.version}/${pkgs.stdenv.hostPlatform.config}
        - -isystem
        - ${pkgs.gcc.cc}/include/c++/${pkgs.gcc.cc.version}/backward
        - -isystem
        - ${pkgs.gcc.cc}/lib/gcc/${pkgs.stdenv.hostPlatform.config}/${pkgs.gcc.cc.version}/include
        - -isystem
        - ${pkgs.gcc.cc}/include
        - -isystem
        - ${pkgs.gcc.cc}/lib/gcc/${pkgs.stdenv.hostPlatform.config}/${pkgs.gcc.cc.version}/include-fixed
        - -isystem
        - ${pkgs.glibc.dev}/include
  '';

  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    nixpkgs.source = pkgs.path;

    clipboard = {
      register = "unnamedplus";
      providers.wl-copy.enable = true;
    };

    extraPackages = with pkgs; [
      gcc
      bear # Run `bear -- make` to generate compile_commands.json for C/C++
      nixfmt # Nix formatter
      ruff # Python formatter/linter
      clang-tools # Provides clang-format for C/C++
      rustfmt # Rust formatter
      shfmt # Bash/shell formatter
      shellcheck # Automatically picked up by bashls for shell linting
      stylua # Lua formatter
      taplo # TOML formatter
    ];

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
      updatetime = 300; # Controls CursorHold popup delay (ms)
      undofile = true;
      splitright = true;
      splitbelow = true;
      winborder = "rounded";
    };

    highlightOverride = {
      NormalFloat.bg = "none";
      FloatBorder.bg = "none";
      FloatTitle.bg = "none";
    };

    globals.mapleader = " ";

    # Auto-show diagnostics if present on the line; otherwise show function hover docs
    autoCmd = [
      {
        event = [ "CursorHold" ];
        callback.__raw = ''
          function()
            local line = vim.api.nvim_win_get_cursor(0)[1] - 1
            local diagnostics = vim.diagnostic.get(0, { lnum = line })
            if #diagnostics > 0 then
              vim.diagnostic.open_float(nil, { focus = false, border = "rounded" })
            else
              local clients = vim.lsp.get_clients({ bufnr = 0 })
              for _, client in ipairs(clients) do
                if client:supports_method("textDocument/hover") then
                  vim.lsp.buf.hover({ silent = true, border = "rounded" })
                  break
                end
              end
            end
          end
        '';
      }
      {
        event = [
          "ColorScheme"
          "VimEnter"
        ];
        callback.__raw = ''
          function()
            local groups = {
              "Normal",
              "NormalNC",
              "EndOfBuffer",
              "LineNr",
              "CursorLineNr",
              "SignColumn",
              "FoldColumn",
              "NormalFloat",
              "FloatBorder",
              "FloatTitle",
              "Pmenu",
              "PmenuSbar",
              "PmenuThumb",
              "BlinkCmpMenu",
              "BlinkCmpMenuBorder",
              "BlinkCmpDoc",
              "BlinkCmpDocBorder",
              "BlinkCmpSignatureHelp",
              "BlinkCmpSignatureHelpBorder",
              "@markup.raw",
              "@markup.raw.block",
              "@markup.raw.markdown_inline",
              "RenderMarkdownCode",
              "RenderMarkdownCodeInline",
              "markdownCode",
              "markdownCodeBlock",
            }
            for _, group in ipairs(groups) do
              vim.api.nvim_set_hl(0, group, { bg = "none" })
            end
          end
        '';
      }
    ];

    plugins = {
      lualine.enable = true;
      web-devicons.enable = true;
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

      # Autocompletion, live docs, parameter hints, and Nerd Font icons
      blink-cmp = {
        enable = true;
        settings = {
          keymap.preset = "enter";
          appearance = {
            use_nvim_cmp_as_default = true;
            nerd_font_variant = "mono";
          };
          completion = {
            documentation = {
              auto_show = true;
              auto_show_delay_ms = 200;
              window.border = "rounded";
            };
            menu = {
              auto_show = true;
              border = "rounded";
              draw = {
                columns = [
                  [ "kind_icon" ]
                  [
                    "label"
                    "label_description"
                  ]
                  [ "kind" ]
                ];
              };
            };
          };
          signature = {
            enabled = true;
            window.border = "rounded";
          };
          sources.default = [
            "lsp"
            "path"
            "buffer"
          ];
        };
      };

      # Format on save (JSON/YAML use lsp_fallback automatically)
      conform-nvim = {
        enable = true;
        settings = {
          format_on_save = {
            lsp_fallback = true;
            timeout_ms = 500;
          };
          formatters_by_ft = {
            rust = [ "rustfmt" ];
            c = [ "clang_format" ];
            cpp = [ "clang_format" ];
            python = [
              "ruff_format"
              "ruff_organize_imports"
            ];
            nix = [ "nixfmt" ];
            sh = [ "shfmt" ];
            bash = [ "shfmt" ];
            lua = [ "stylua" ];
            toml = [ "taplo" ];
          };
        };
      };

      treesitter = {
        enable = true;
        grammarPackages = with pkgs.vimPlugins.nvim-treesitter.builtGrammars; [
          rust
          c
          cpp
          python
          asm
          nix
          bash
          lua
          json
          yaml
          toml
          dockerfile
          regex
          vim
          vimdoc
          markdown
          markdown_inline
        ];
        settings = {
          highlight.enable = true;
          indent.enable = true;
        };
      };

      lsp = {
        enable = true;
        servers = {
          pyright.enable = true;
          nil_ls.enable = true;
          rust_analyzer = {
            enable = true;
            installCargo = true;
            installRustc = true;
          };
          clangd = {
            enable = true;
            extraOptions = {
              cmd = [
                "clangd"
                "--background-index"
                "--clang-tidy"
              ];
            };
          };
          asm_lsp.enable = true;
          bashls.enable = true;
          lua_ls.enable = true;
          jsonls.enable = true;
          yamlls.enable = true;
          taplo.enable = true;
          marksman.enable = true;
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
      # Telescope
      {
        mode = "n";
        key = "<leader>ff";
        action = "<cmd>Telescope find_files<cr>";
        options.desc = "Find files";
      }
      {
        mode = "n";
        key = "<leader>fg";
        action = "<cmd>Telescope live_grep<cr>";
        options.desc = "Live grep";
      }
      {
        mode = "n";
        key = "<leader>fb";
        action = "<cmd>Telescope buffers<cr>";
        options.desc = "Find buffers";
      }

      # LSP (JetBrains-style actions)
      {
        mode = "n";
        key = "K";
        action = "<cmd>lua vim.lsp.buf.hover({ border = \"rounded\" })<cr>";
        options.desc = "Hover docs";
      }
      {
        mode = "n";
        key = "<leader>gd";
        action = "<cmd>lua vim.lsp.buf.definition()<cr>";
        options.desc = "Go to definition";
      }
      {
        mode = "n";
        key = "<leader>gr";
        action = "<cmd>Telescope lsp_references<cr>";
        options.desc = "Find references";
      }
      {
        mode = "n";
        key = "<leader>rn";
        action = "<cmd>lua vim.lsp.buf.rename()<cr>";
        options.desc = "Rename symbol";
      }
      {
        mode = "n";
        key = "<leader>ca";
        action = "<cmd>lua vim.lsp.buf.code_action()<cr>";
        options.desc = "Code action";
      }

      {
        mode = "v";
        key = ">";
        action = ">gv";
        options.desc = "Indent right and keep selection";
      }
      {
        mode = "v";
        key = "<";
        action = "<gv";
        options.desc = "Indent left and keep selection";
      }

      # Telekasten
      {
        mode = "n";
        key = "<leader>nf";
        action = "<cmd>Telekasten find_notes<cr>";
        options.desc = "Find notes";
      }
      {
        mode = "n";
        key = "<leader>ng";
        action = "<cmd>Telekasten search_notes<cr>";
        options.desc = "Grep notes";
      }
      {
        mode = "n";
        key = "<leader>nd";
        action = "<cmd>Telekasten goto_today<cr>";
        options.desc = "Daily note";
      }
      {
        mode = "n";
        key = "<leader>nn";
        action = "<cmd>Telekasten new_note<cr>";
        options.desc = "New note";
      }
      {
        mode = "n";
        key = "<leader>nb";
        action = "<cmd>Telekasten show_backlinks<cr>";
        options.desc = "Show backlinks";
      }
      {
        mode = "n";
        key = "<leader>nl";
        action = "<cmd>Telekasten insert_link<cr>";
        options.desc = "Insert wikilink";
      }
      {
        mode = "n";
        key = "<leader>nt";
        action = "<cmd>Telekasten show_tags<cr>";
        options.desc = "Show tags";
      }

      # Yazi
      {
        mode = [
          "n"
          "v"
        ];
        key = "<leader>-";
        action = "<cmd>Yazi<cr>";
        options.desc = "Open Yazi at current file";
      }
      {
        mode = "n";
        key = "<leader>cw";
        action = "<cmd>Yazi cwd<cr>";
        options.desc = "Open Yazi in cwd";
      }
      {
        mode = "n";
        key = "<leader>yr";
        action = "<cmd>Yazi toggle<cr>";
        options.desc = "Resume last Yazi session";
      }
    ];
  };
}
