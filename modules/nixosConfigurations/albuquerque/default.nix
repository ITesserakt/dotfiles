{
  self,
  inputs,
  ...
}:
{
  flake.nixosConfigurations.albuquerque = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      albuquerque
      base
      filesystem
      nh
      nix
      ssh
      stylix
      tailscale
    ];
  };

  flake.nixosModules.albuquerque = { config, ... }: {
    imports = [
      inputs.nixos-wsl.nixosModules.default
      ./_hardware-configuration.nix
    ];

    system.stateVersion = "26.05";
    wsl = {
      enable = true;
      defaultUser = "mars";
      docker-desktop.enable = false;
      interop.register = true;
      wslConf.automount.enabled = true;
    };
    networking.hostName = "albuquerque";

    nix.settings.trusted-users = [
      "@wheel"
      "nixremote"
    ];

    boot.binfmt.emulatedSystems = [ "aarch64-linux" ];
    nix.settings.extra-platforms = [ "aarch64-linux" ];

    nix.gc = {
      automatic = true;
      dates = "weekly";
      persistent = true;
    };

    environment.sessionVariables = {
      DOTNET_SYSTEM_GLOBALIZATION_INVARIANT = 1;
    };

    programs.direnv.enable = true;
    programs.direnv.nix-direnv.enable = true;
    programs.direnv.silent = true;

    users.users.nixremote = {
      createHome = true;
      description = "User for remote nix builds";
      isSystemUser = true;
      useDefaultShell = true;
      openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILJMVUbTJOaZLT2yHgip66q3ohdA4vNiobd9RA5R/Em2 apfel@MacBook-Air-Vladimir.local"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFDYlye1MjQ/N52Zt52No2UafXkxpqsCOm6ZsLr9BQFL pomme@nixos"
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDC31k8LBBqMZ/CddwgfDGtXBwkYa7+/UcGIwhMNr/ge root@nixos"
      ];
      group = "nixremote";
    };
    users.users.mars.openssh.authorizedKeys.keys =
      config.users.users.nixremote.openssh.authorizedKeys.keys;
    users.groups.nixremote = { };
  };
}
