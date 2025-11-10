{
  programs.nixvim.plugins = {
    dap-lldb.enable = true;
    rustaceanvim = {
      enable = true;
      settings = {
        tools.enable_clippy = true;
        server = {
          default_settings.inlayHintslifetimeElisionHints.enable = "always";
          rust-analyzer = {
            cargo.allFeatures = true;
            check.command = "clippy";
            rustfmt.extraArgs = ["--unstable-features"];
          };
        };
      };
    };
  };
}
