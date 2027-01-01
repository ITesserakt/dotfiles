{ inputs, self, ... }:
{
  flake.nixosModules.hyprland =
    { pkgs, ... }:
    {
      nixpkgs.overlays = [
        (self.meta.mkCrossPkgsFor {
          pkgs = cross: system: {
            # hyprland = cross.hyprland;
            xdg-desktop-portal-hyprland = inputs.hyprland.packages.${system}.xdg-desktop-portal-hyprland;
          };
          overlays = [
            inputs.hyprland.overlays.default
          ];
        })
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
