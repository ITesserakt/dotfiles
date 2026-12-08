{ inputs, ... }: {
  perSystem =
    { pkgs, ... }:
    let
      version = "1.5.0";
      wayshot-src = inputs.wayshot;
    in
    {
      packages.wayshot = pkgs.rustPlatform.buildRustPackage {
        pname = "wayshot";
        inherit version;

        src = wayshot-src;

        nativeBuildInputs = with pkgs; [
          gnumake
          pkg-config
        ];

        buildInputs = with pkgs; [
          wayland
          glib
          pango
          libGL
          libjxl
          libgbm
        ];

        cargoHash = "sha256-J7ZKWx258bBCNBd061aCeKgTdcWMUF4yzAiIa9l8ZRA=";

        doCheck = false;
      };
    };
}
