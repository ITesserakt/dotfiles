{ inputs, ... }: {
  perSystem =
    {
      pkgs,
      ...
    }:
    {
      packages.nu_plugin_clipboard =
        let
          version = pkgs.nushell.version;
        in
        pkgs.rustPackages.rustPlatform.buildRustPackage {
          src = inputs.nu_plugin_clipboard;
          name = "nu_plugin_clipboard";
          inherit version;

          cargoHash = "sha256-tJ+xxrQHvX2tk1CMSn1wL7VrnqA4znzaaBuD3oyrzx4=";

          meta.mainProgram = "nu_plugin_clipboard";
        };
    };
}
