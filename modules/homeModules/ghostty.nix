{
  flake.homeModules.ghostty = { pkgs, ... }: {
    programs.ghostty.enable = true;
    programs.ghostty.package =
      if with pkgs.stdenv.hostPlatform; isDarwin && isAarch64 then pkgs.ghostty-bin else pkgs.ghostty;

    programs.ghostty.settings = {
      font-family = "Monaspace Krypton Var";
      font-size = 13;
      background-blur = true;
    };
  };
}
