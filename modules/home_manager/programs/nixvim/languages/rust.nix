{
  programs.nixvim.plugins = {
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
