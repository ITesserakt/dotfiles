{ inputs, ... }: {
  flake.homeModules.inshellah =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    let
      inshellah = inputs.inshellah.packages.${pkgs.stdenv.hostPlatform.system}.default;
    in
    {
      home.activation.inshellah-index = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        PATH="${pkgs.nushell}/bin:$PATH" \
          ${inshellah}/bin/inshellah index ${config.home.profileDirectory}
      '';
    };
}
