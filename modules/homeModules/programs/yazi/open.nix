{
  flake.homeModules.yazi = let
    mkOpenRules = map (
      {use, ...} @ rule: rule // {use = use ++ ["default" "reveal"];}
    );
  in {
    programs.yazi.settings.open.rules = mkOpenRules [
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
        use = ["edit" "web_browser"];
      }
      {
        mime = "image/gif";
        use = ["web_browser"];
      }
      {
        mime = "image/*";
        use = ["view_image" "web_browser"];
      }
      {
        mime = "application/pdf";
        use = ["view_document" "web_browser"];
      }
      {
        mime = "audio/*";
        use = ["play_audio"];
      }
      {
        mime = "video/*";
        use = ["play_video" "web_browser"];
      }
      {
        url = "*/";
        use = ["reveal" "git" "create_zip"];
      }
      {
        mime = "text/*";
        use = ["edit"];
      }
      {
        url = "*";
        use = [];
      }
    ];
  };
}
