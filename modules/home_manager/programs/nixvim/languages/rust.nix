{
  programs.nixvim.plugins = {
    conform-nvim = {
      settings = {
        formatters_by_ft = {
          rust = ["rustfmt"];
        };
      };
    };
    rustaceanvim = {
      enable = true;
      settings = {
        server = {
          cmd = ["rust-analyzer"];
          rust-analyzer = {
            check.command = "clippy";
            rustfmt.extraArgs = ["--unstable-features"];
          };
        };
      };
    };
  };
}
