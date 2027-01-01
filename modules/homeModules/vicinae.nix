{ inputs, self, ... }:
{
  flake.nixosModules.extra-substituters = {
    nix.settings = {
      extra-substituters = [ "https://vicinae.cachix.org" ];
      extra-trusted-public-keys = [ "vicinae.cachix.org-1:1kDrfienkGHPYbkpNj1mWTr7Fm1+zcenzgTizIcI3oc=" ];
    };
  };

  flake.homeModules.vicinae = { pkgs, ... }: {
    imports = [
      inputs.vicinae.homeManagerModules.default
    ];

    nixpkgs.overlays = [
      inputs.vicinae.overlays.default
      # broken
      # (self.meta.mkCrossPkgsFor {
      #   pkgs = cross: system: {
      #     vicinae = cross.vicinae;
      #   };
      # })
    ];

    programs.vicinae = {
      enable = true;
      package = pkgs.vicinae;
      systemd.enable = true;
      settings = {
        pop_to_root_on_close = true;
        launcher_window.blur.enabled = true;
      };
    };
  };
}
