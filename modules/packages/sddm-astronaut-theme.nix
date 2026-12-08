{ inputs, ... }: {
  perSystem =
    { pkgs, ... }:
    {
      packages.sddm-astronaut-theme = pkgs.stdenvNoCC.mkDerivation {
        pname = "sddm-astronaut-theme";
        version = "1.2";

        src = inputs.sddm-astonaut-theme;

        dontWrapQtApps = true;
        propagatedBuildInputs = with pkgs.kdePackages; [
          qtsvg
        ];

        installPhase =
          let
            basePath = "$out/share/sddm/themes/sddm-astronaut-theme";
          in
          ''
            		mkdir -p ${basePath}
            		cp -r $src/* ${basePath}
            	'';
      };
    };
}
