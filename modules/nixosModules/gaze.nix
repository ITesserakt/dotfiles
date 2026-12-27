{ inputs, self, ... }: {
  flake.nixosModules.gaze = { pkgs, ... }: {
    imports = [
      inputs.gaze.nixosModules.default
    ];

    nixpkgs.overlays = [
      # Cross building gaze is broken for now (openvino and gaze-gui)
      # (self.meta.mkCrossPkgsFor {
      #   pkgs = cross: system: {
      #     gaze = cross.gaze;
      #     gaze-gui = cross.gaze-gui;
      #     gaze-cli = cross.gaze-cli;
      #   };
      #   overlays = [ inputs.gaze.overlays.default ];
      # })
      inputs.gaze.overlays.default
    ];

    services.gaze = {
      enable = true;
      gui.enable = true;
      gui.package = pkgs.gaze-gui;
      package = pkgs.gaze;
    };
  };
}
