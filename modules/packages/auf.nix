{ inputs, ... }: {
  perSystem = { pkgs, ... }: {
    packages.auf = pkgs.rustPlatform.buildRustPackage {
      pname = "auf";
      version = "0.1";

      src = inputs.auf;

      cargoHash = "sha256-hqatOKS1iEuLmdjND15sS9quEjNzHfrYLrOqDNtz8Zc=";
    };
  };
}
