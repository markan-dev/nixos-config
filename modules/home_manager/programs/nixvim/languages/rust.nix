{
  programs.nixvim.plugins = {
    conform-nvim = {
      settings = {
        formatters_by_ft.rust = {
          lsp_format = "prefer";
        };
      };
    };
    rustaceanvim = {
      enable = true;
      settings = {
        server = {
          default_settings = {
            rust-analyzer = {
              check.command = "clippy";
              rustfmt.extraArgs = ["--unstable-features"];
            };
          };
        };
      };
    };
  };
}
