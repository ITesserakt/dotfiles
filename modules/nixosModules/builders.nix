{
  flake.nixosModules.builders = {
    nix = {
      distributedBuilds = true;
      buildMachines = [
        {
          hostName = "100.68.130.72";
          sshUser = "nixremote";
          systems = [
            "x86_64-linux"
            "aarch64-linux"
          ];
          protocol = "ssh-ng";
          maxJobs = 2;
          speedFactor = 0.25;
          supportedFeatures = [
            "nixos-test"
            "kvm"
            "big-parallel"
          ];
        }
      ];

      settings = {
        extra-substituters = [
          "ssh-ng://nixremote@100.68.130.72"
        ];

        fallback = true;

        trusted-public-keys = [

        ];
      };
    };
  };
}
