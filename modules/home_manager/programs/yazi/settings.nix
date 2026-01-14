{
  lib,
  config,
  ...
}:
with builtins; let
  cfg = config.custom.programs.yazi;
  global = config.custom.global;

  mkOpeners = mapAttrs (
    _: {
      run,
      desc ? "",
      orphan ? true,
      block ? false,
    }: [{inherit desc orphan run block;}]
  );

  mkOpenRules = default_rules:
    map ({use, ...} @ rule: rule // {use = use ++ default_rules;});
in {
  config = lib.mkIf cfg.enable {
    programs.yazi.settings = {
      mgr = {
        linemode = "size";
        scrolloff = 255;
        ratio = [1 2 3];
      };
      open = {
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
            url = "*/";
            use = ["terminal" "git_cli" "create_zip"];
          }
          {
            mime = "{text,application}/*";
            use = ["edit" "terminal"];
          }
          {
            mime = "text/html";
            use = ["web_browser"];
          }
          {
            mime = "image/*";
            use = ["view_image"];
          }
          {
            mime = "application/pdf";
            use = ["view_document"];
          }
          {
            mime = "{audio,video}/*";
            use = ["play"];
          }
          {
            url = "*";
            use = [];
          }
        ];
      };
      opener = with global.cmd;
        mkOpeners {
          edit = {
            run = "${editor} %s";
            desc = "Edit";
          };
          blocking_edit = {
            run = "${editor} %s";
            block = true;
          };
          terminal = {
            run = "${terminal} -e %s";
            desc = "Terminal";
          };
          git_cli = {
            run = "${gitCli} %s";
            desc = "Git CLI";
          };
          create_zip = {
            run = "${terminal} -e ${createZip} %s1";
            desc = "Create ZIP";
          };
          extract = {
            run = "ya pub extract --list %s";
            desc = "Extract here";
          };
          select_app = {
            run = "xdg-open %s";
            desc = "Select app";
          };
          play = {
            run = "${videoPlayer} %s";
            desc = "Play";
          };
          view_image = {
            run = "${imageViewer} %s";
            desc = "View";
          };
          view_document = {
            run = "${documentViewer} %s";
            desc = "View";
          };
          web_browser = {
            run = "${webBrowser} %s";
            desc = "Browser";
          };
          reveal = {
            run = ''${terminal} -d "$(dirname "%s1")"'';
            desc = "Reveal";
          };
        };
    };
  };
}
