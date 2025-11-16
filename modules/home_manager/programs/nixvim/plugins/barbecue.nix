{config, ...}: {
  programs.nixvim.plugins.barbecue = {
    enable = true;
    settings = {
      theme.__raw = with config.colorScheme.palette; ''
        {
          normal = { bg = "#${base00}" },
        }
      '';
    };
  };
}
