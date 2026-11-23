{
  flake.homeModules.omnivm = {
    programs.omnivm = {
      enable = true;
      launchd.enable = true;
    };
  };
}
