{ inputs, self, ... }:
{
  flake.modules.darwin.mac-air =
    { pkgs, ... }:
    {
      users.users.apfel = {
        uid = 502;
        description = "apfel";
        shell = pkgs.fish;
      };

      users.knownUsers = [ "apfel" ];
      programs.fish.enable = true;
    };

  flake.homeConfigurations.apfel = inputs.home-manager.lib.homeManagerConfiguration {
    pkgs = import inputs.nixpkgs {
      system = "aarch64-darwin";
      config.allowUnfree = true;
      overlays = [
        (self.meta.mkOverlay (
          { ... }: {
            zotero =
              (import (builtins.getFlake "github:NixOS/nixpkgs/44a91898084f46797b5fac650c7e8c9ac38c43d4") {
                system = "aarch64-darwin";
              }).zotero;
          }
        ))
      ];
    };

    modules = with self.homeModules; [
      apfel
      base
      bat
      carapace
      direnv
      eza
      fish
      ghostty
      git
      helix
      mac-app-util
      nh
      nix-index
      nix-search-tv
      nushell
      oh-my-posh
      spotify
      stylix
      syncthing
      vicinae
      yazi
      zed-editor
      zen-browser
      zoxide
    ];
  };

  flake.homeModules.apfel =
    { pkgs, ... }:
    {
      home.username = "apfel";
      home.homeDirectory = "/Users/apfel";
      home.stateVersion = "26.05";

      nixpkgs.config.allowUnfree = true;

      home.shell.enableNushellIntegration = true;
      home.shell.enableZshIntegration = true;

      home.pointerCursor.enable = false;

      home.packages = with pkgs; [
        obsidian
        zotero
        omniwm
      ];
    };
}
