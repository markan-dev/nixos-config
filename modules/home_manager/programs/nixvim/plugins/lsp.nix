{
  programs.nixvim.plugins.lsp = {
    enable = true;
    servers = {
      basedpyright = {
        enable = true;
        settings = {
          basedpyright = {
            analysis = {
              typeCheckingMode = "strict";
              diagnosticMode = "workspace";
            };
          };
        };
      };
      bashls.enable = true;
      biome.enable = true;
      clangd = {
        enable = true;
        package = null;
      };
      docker_compose_language_service.enable = true;
      dockerls.enable = true;
      cssls.enable = true;
      jsonls.enable = true;
      lua_ls.enable = true;
      marksman.enable = true;
      neocmake.enable = true;
      nixd.enable = true;
      ruff.enable = true;
      rust_analyzer = {
        enable = true;
        installCargo = false;
        installRustc = false;
        settings = {
          check.command = "clippy";
        };
      };
      stylelint_lsp.enable = true;
      superhtml.enable = true;
      taplo.enable = true;
      ts_ls.enable = true;
      typos_lsp.enable = true;
      yamlls.enable = true;
    };

    keymaps = {
      diagnostic = {
        "<leader>q" = {
          mode = "n";
          action = "setloclist";
          desc = "Open diagnostic quickfix list";
        };
      };

      extra = [
        {
          mode = "n";
          key = "grr";
          action.__raw = "require('telescope.builtin').lsp_references";
          options.desc = "Goto references";
        }
        {
          mode = "n";
          key = "gri";
          action.__raw = "require('telescope.builtin').lsp_implementations";
          options.desc = "Goto implementation";
        }
        {
          mode = "n";
          key = "grd";
          action.__raw = "require('telescope.builtin').lsp_definitions";
          options.desc = "Goto definition";
        }
        {
          mode = "n";
          key = "gO";
          action.__raw = "require('telescope.builtin').lsp_document_symbols";
          options.desc = "Open document symbols";
        }
        {
          mode = "n";
          key = "gW";
          action.__raw = "require('telescope.builtin').lsp_dynamic_workspace_symbols";
          options.desc = "Open workspace symbols";
        }
        {
          mode = "n";
          key = "grt";
          action.__raw = "require('telescope.builtin').lsp_type_definitions";
          options.desc = "Goto type definition";
        }
      ];

      lspBuf = {
        "grn" = {
          action = "rename";
          desc = "Rename";
        };
        "gra" = {
          mode = ["n" "x"];
          action = "code_action";
          desc = "Goto code action";
        };
        "grD" = {
          action = "declaration";
          desc = "Goto declaration";
        };
      };
    };

    onAttach = ''
      local map = function(keys, func, desc)
        vim.keymap.set('n', keys, func, { buffer = bufnr, desc = 'LSP: ' .. desc })
      end

      local function client_supports_method(client, method, bufnr)
        if vim.fn.has 'nvim-0.11' == 1 then
          return client:supports_method(method, bufnr)
        else
          return client.supports_method(method, { bufnr = bufnr })
        end
      end

      local client = vim.lsp.get_client_by_id(event.data.client_id)
      if client and client_supports_method(client, vim.lsp.protocol.Methods.textDocument_documentHighlight, event.buf) then
        local highlight_augroup = vim.api.nvim_create_augroup('kickstart-lsp-highlight', { clear = false })
        vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
          buffer = event.buf,
          group = highlight_augroup,
          callback = vim.lsp.buf.document_highlight,
        })

        vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
          buffer = event.buf,
          group = highlight_augroup,
          callback = vim.lsp.buf.clear_references,
        })

        vim.api.nvim_create_autocmd('LspDetach', {
          group = vim.api.nvim_create_augroup('kickstart-lsp-detach', { clear = true }),
          callback = function(event2)
            vim.lsp.buf.clear_references()
            vim.api.nvim_clear_autocmds { group = 'kickstart-lsp-highlight', buffer = event2.buf }
          end,
        })
      end

      if client and client_supports_method(client, vim.lsp.protocol.Methods.textDocument_inlayHint, event.buf) then
        map('<leader>th', function()
          vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf })
        end, 'Toggle inlay hints')
      end
    '';
  };
}
