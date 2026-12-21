{ inputs, ... }:
{
  flake.nixosModules.hyprland =
    { pkgs, ... }:
    {
      nixpkgs.overlays = [
        (
          final: prev:
          let
            isAarch64-linux =
              with prev.stdenv.hostPlatform;
              isAarch64 && isLinux && prev.stdenv.buildPlatform.isAarch64;
            crossPkgs = import inputs.hyprland.inputs.nixpkgs {
              localSystem = "x86_64-linux";
              crossSystem = "aarch64-linux";
              overlays = [ inputs.hyprland.overlays.default ];
            };
          in
          prev.lib.optionalAttrs isAarch64-linux {
            hyprland = crossPkgs.hyprland;
            xdg-desktop-portal-hyprland =
              inputs.hyprland.packages.${prev.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
          }
        )
      ];

      programs.hyprland = {
        enable = true;
        withUWSM = false;
      };

      nix.settings.extra-substituters = [
        "https://hyprland.cachix.org"
      ];
      nix.settings.extra-trusted-public-keys = [
        "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
      ];

      xdg.portal.enable = true;
      xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-hyprland ];
    };
}
