local home = vim.fn.expand("~")

return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      opts.servers = opts.servers or {}

      -- Keep your existing servers intact (jdtls, etc.)
      -- opts.servers.sonarlint = {
      --   cmd = {
      --     "java",
      --     "-jar",
      --     home .. "/tools/sonarlint43/target/sonarlint-language-server-4.3-SNAPSHOT.jar",
      --     "-stdio",
      --   },
      --   filetypes = { "java" },
      --   root_dir = require("lspconfig.util").root_pattern(
      --     "sonarlint.json",
      --     "sonarlint.yaml",
      --     "pom.xml",
      --     "build.gradle",
      --     ".git"
      --   ),
      --   settings = {
      --     sonarlint = {
      --       -- optional things
      --       telemetry = false,
      --       configuration = {
      --         rules = {
      --           -- ["java:S106"] = "off", -- example disable
      --         },
      --       },
      --     },
      --   },
      -- }

      -- opts.servers.lemminx = {
      --   cmd = { "lemminx" }, -- Mason puts this on your PATH
      --   filetypes = { "xml", "xsd", "xsl", "xslt", "svg" },
      --   settings = {
      --     xml = {
      --       format = { enabled = true, splitAttributes = true },
      --       catalogs = {},
      --       validation = { enabled = true },
      --       completion = { autoCloseTags = true },
      --     },
      --   },
      -- }

      opts.servers.lua_ls = {
        capabilities = require("blink.cmp").get_lsp_capabilities(),
        settings = {
          Lua = {
            runtime = {
              version = "LuaJIT",
              path = vim.split(package.path, ";"),
            },
            workspace = {
              checkThirdParty = false,
              -- Only include Neovim runtime files and your config
              library = {
                vim.env.VIMRUNTIME,
                "${3rd}/luv/library",
                "${3rd}/vim/library",
                "${3rd}/busted/library",
              },
              ignoreDir = {
                ".git",
                "node_modules",
                "dist",
                "build",
                "__pycache__",
              },
              maxPreload = 500, -- default ~2000
              preloadFileSize = 150, -- skip huge files
            },
            diagnostics = {
              globals = { "vim" },
            },
          },
        },
      }

      opts.servers.jedi_language_server = {
        settings = {
          jedi = {
            completion = {
              enable = true,
              fuzzy = true,
            },
            diagnostics = {
              enable = true,
            },
            hover = {
              enable = true,
            },
            symbols = {
              enable = true,
            },
          },
        },
      }
      return opts
    end,
  },

  -- Java LSP support
  {
    "mfussenegger/nvim-jdtls",
    dependencies = {
      "mason-org/mason.nvim",
      "mason-org/mason-lspconfig.nvim",
      "mfussenegger/nvim-dap", -- debugging core
      "jay-babu/mason-nvim-dap.nvim", -- auto installs adapters
    },
  },

  {
    "epwalsh/obsidian.nvim",
    opts = {
      workspaces = { { name = "Notes", path = "~/Notes" } },
      completion = { nvim_cmp = false },
    },
    ft = { "markdown" },
  },

  {
    "MeanderingProgrammer/render-markdown.nvim",
    version = "*", -- or a specific tag
    ft = { "markdown" },
    cmd = { "RenderMarkdown", "RenderMarkdownToggle", "RenderMarkdownConfig" },

    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-tree/nvim-web-devicons", -- optional but gives nice icons
    },

    config = function()
      require("render-markdown").setup({
        enable = true,
        file_types = { "markdown" },

        render = {
          heading = {
            bold = true,
            sign = true,
            icons = { "󰎤", "󰎧", "󰎪", "󰎭", "󰎰", "󰎳" },
          },
          code = {
            style = "full",
            border = "rounded",
            language = "visible",
          },
          list = {
            markers = { "•", "◦", "▪" },
            checkboxes = {
              unchecked = "",
              checked = "",
              pending = "",
            },
          },
          link = { underline = true },
          table = { border = true },
          frontmatter = { conceal = true },
        },

        performance = { max_lines = 5000 },
      })

      -- optional manual keymap
      -- vim.keymap.set("n", "<leader>mr", "<cmd>RenderMarkdownToggle<CR>", { desc = "Toggle Markdown Render" })
    end,
  },

  -- {
  --   "ellisonleao/glow.nvim",
  --   ft = { "markdown" },
  --   cmd = "Glow",
  --   config = function()
  --     vim.keymap.set("n", "<leader>mp", function()
  --       vim.cmd([[ Glow ]])
  --     end, { noremap = true, silent = true, desc = "Markdown Preview (Glow)" })
  --     require("glow").setup({
  --       -- full path to the glow binary (default: use system PATH)
  --       glow_path = "C:/Users/600078/.bin/glow.exe",
  --
  --       -- style options: "dark" | "light" | "auto"
  --       style = "dark",
  --
  --       -- border style for floating window
  --       border = "rounded",
  --
  --       -- width ratio relative to editor window
  --       width_ratio = 0.9,
  --       height_ratio = 0.9,
  --       pager = true,
  --     })
  --   end,
  -- },

  -- {
  --   "iamcco/markdown-preview.nvim",
  --   verion = false,
  --   build = "cd app && npm install",
  --   cmd = { "MarkdownPreview", "MarkdownPreviewToggle", "MarkdownPreviewStop" },
  --   ft = { "markdown" },
  --   config = function()
  --     -- open preview in your default browser automatically
  --     vim.g.mkdp_auto_start = 0
  --     vim.g.mkdp_auto_close = 1
  --     vim.g.mkdp_refresh_slow = 0
  --     vim.g.mkdp_browser = "" -- leave empty for default system browser
  --   end,
  -- },

  -- Snippet engine (required for blink.cmp)
  {
    "L3MON4D3/LuaSnip",
    build = "make install_jsregexp",
    opts = {},
  },

  -- Blink.cmp - Primary completion engine (super fast)
  -- Snippet engine (required)
  {
    "L3MON4D3/LuaSnip",
    build = "make install_jsregexp",
    opts = {},
  },

  -- Blink compatibility layer (REQUIRED for TabNine)
  {
    "saghen/blink.compat",
  },

  -- TabNine (AI)
  {
    "codota/tabnine-nvim",
    build = "./dl_binaries.sh",
    opts = {
      max_lines = 1000,
      max_num_results = 5,
      sort = true,
      run_on_every_keystroke = true,
      snippet_placeholder = "..",
    },
    config = function()
      require("tabnine").setup({})
    end,
  },

  -- Blink.cmp (completion engine)
  {
    "saghen/blink.cmp",
    dependencies = {
      "L3MON4D3/LuaSnip",
      "saghen/blink.compat",
      "windwp/nvim-autopairs",
    },
    opts = {

      -- 🔑 Keymaps
      keymap = {
        preset = "default",

        ["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
        ["<C-e>"] = { "hide" },

        ["<C-n>"] = { "select_next" },
        ["<C-p>"] = { "select_prev" },

        ["<Tab>"] = { "accept", "fallback" },
        ["<S-Tab>"] = { "select_prev", "fallback" },

        ["<CR>"] = { "fallback" }, -- autopairs owns Enter
      },

      -- 🧩 Completion behavior
      completion = {
        menu = {
          auto_show = true,
        },
        documentation = {
          auto_show = true,
        },
        list = {
          selection = {
            preselect = true,
            auto_insert = false,
          },
        },
        ghost_text = {
          enabled = true,
        },
      },

      -- 🎨 Appearance
      appearance = {
        use_nvim_cmp_as_default = false,
        nerd_font_variant = "mono",
      },

      -- 🔌 Sources
      sources = {
        default = {
          "tabnine",
          "lsp",
          "snippets",
          "buffer",
          "path",
        },

        providers = {
          tabnine = {
            name = "tabnine",
            module = "blink.compat.source",
            score_offset = 2000, -- AI wins
          },

          lsp = {
            score_offset = 0,
          },

          snippets = {
            score_offset = -10,
          },

          buffer = {
            score_offset = -20,
          },

          path = {
            score_offset = -30,
          },
        },
      },

      -- 🧠 Signature help
      signature = {
        enabled = true,
      },
    },
  },
  -- {
  --   "hrsh7th/nvim-cmp",
  --   enabled = false,
  --   event = { "InsertEnter", "CmdlineEnter" },
  --   dependencies = {
  --     "hrsh7th/cmp-nvim-lsp",
  --     "hrsh7th/cmp-buffer",
  --     "hrsh7th/cmp-path",
  --     "hrsh7th/cmp-cmdline",
  --     "saadparwaiz1/cmp_luasnip",
  --     "L3MON4D3/LuaSnip",
  --     "onsails/lspkind-nvim",
  --   },
  --   config = function()
  --     local cmp = require("cmp")
  --     local luasnip = require("luasnip")
  --     local lspkind = require("lspkind")
  --
  --     cmp.setup({
  --       snippet = {
  --         expand = function(args)
  --           luasnip.lsp_expand(args.body)
  --         end,
  --       },
  --       mapping = cmp.mapping.preset.insert({
  --         ["<C-b>"] = cmp.mapping.scroll_docs(-4),
  --         ["<C-f>"] = cmp.mapping.scroll_docs(4),
  --         ["<C-Space>"] = cmp.mapping.complete(),
  --         ["<C-e>"] = cmp.mapping.abort(),
  --         ["<CR>"] = cmp.mapping.confirm({ select = true }),
  --         ["<Tab>"] = cmp.mapping(function(fallback)
  --           if cmp.visible() then
  --             cmp.select_next_item()
  --           elseif luasnip.expand_or_jumpable() then
  --             luasnip.expand_or_jump()
  --           else
  --             fallback()
  --           end
  --         end, { "i", "s" }),
  --         ["<S-Tab>"] = cmp.mapping(function(fallback)
  --           if cmp.visible() then
  --             cmp.select_prev_item()
  --           elseif luasnip.jumpable(-1) then
  --             luasnip.jump(-1)
  --           else
  --             fallback()
  --           end
  --         end, { "i", "s" }),
  --       }),
  --       sources = cmp.config.sources({
  --         { name = "nvim_lsp" },
  --         { name = "luasnip" },
  --         { name = "buffer" },
  --         { name = "path" },
  --       }),
  --       formatting = {
  --         format = lspkind.cmp_format({
  --           mode = "symbol_text",
  --           maxwidth = 50,
  --           ellipsis_char = "...",
  --         }),
  --       },
  --       experimental = {
  --         ghost_text = true,
  --       },
  --     })
  --
  --     -- Cmdline completion
  --     cmp.setup.cmdline("/", {
  --       mapping = cmp.mapping.preset.cmdline(),
  --       sources = {
  --         { name = "buffer" },
  --       },
  --     })
  --     cmp.setup.cmdline(":", {
  --       mapping = cmp.mapping.preset.cmdline(),
  --       sources = cmp.config.sources({
  --         { name = "path" },
  --       }, {
  --         { name = "cmdline" },
  --       }),
  --     })
  --   end,
  -- },
  {
    "supermaven-inc/supermaven-nvim",
    enabled = false,
    config = function()
      require("supermaven-nvim").setup({
        keymaps = {
          accept_suggestion = "<C-l>", -- accept inline suggestion
          accept_word = "<C-j>",
          clear_suggestion = "<C-]>",
        },
        log_level = "error", -- optional: reduce messages
      })
    end,
  },
  {
    "codota/tabnine-nvim",
    build = "./dl_binaries.sh",
    opts = {
      max_lines = 1000,
      max_num_results = 5,
      sort = true,
      run_on_every_keystroke = true,
      snippet_placeholder = "..",
    },
    config = function()
      require("tabnine").setup({})
    end,
  },
}
