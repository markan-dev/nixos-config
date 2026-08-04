{inputs, ...}: {
  perSystem = {pkgs, ...}: {
    packages.git = inputs.wrapper-modules.wrappers.git.wrap {
      inherit pkgs;

      settings = {
        pull.rebase = false;
        init.defaultBranch = "main";
        user = {
          name = "markan";
          email = "marek.kandulski@proton.me";
        };
      };
    };
  };
}
