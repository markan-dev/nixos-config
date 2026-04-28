{
  flake.homeModules.yazi = let
    mkOpenRules = default_rules:
      map (
        {use, ...} @ rule:
          rule
          // {
            use = use ++ default_rules;
          }
      );
  in {
    programs.yazi.settings.open = {
      rules = mkOpenRules ["select_app" "reveal"] [
        {
          url = "bulk-{create,rename}.txt";
          use = ["blocking_edit"];
        }
        {
          mime = "application/{zip,rar,7z*,tar,gzip,xz,zstd,bzip*,lzma,compress,archive,cpio,arj,xar,ms-cab*}";
          use = ["extract"];
        }
        {
          mime = "text/html";
          use = ["web_browser" "edit"];
        }
        {
          mime = "image/*";
          use = ["view_image" "edit_image"];
        }
        {
          mime = "application/pdf";
          use = ["view_document" "edit_image"];
        }
        {
          mime = "audio/*";
          use = ["play_audio"];
        }
        {
          mime = "video/*";
          use = ["play_video"];
        }
        {
          url = "*/";
          use = ["terminal" "git_cli" "create_zip"];
        }
        {
          mime = "text/*";
          use = ["edit" "terminal"];
        }
        {
          url = "*";
          use = [];
        }
      ];
    };
  };
}
