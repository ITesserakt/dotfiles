{
  flake.homeModules.omniwm = {
    programs.omniwm = {
      enable = true;
      launchd.enable = true;
    };
  };
}
