{
  self,
  lib,
  ...
}:
{
  flake.nixosConfigurations.mac-air = lib.nixosSystem {
    modules = with self.nixosModules; [
      appimage
      asahi
      base
      # self.modules.nixos.box64-binfmt
      beesd
      btrfs
      builders
      # driftwm
      extra-substituters
      filesystem
      gaze
      hyprland
      mac-air
      nh
      nix
      noctalia-greeter
      pomme
      stylix
      tailscale
      toshy-emulation
    ];
  };

  flake.nixosModules.mac-air =
    {
      lib,
      config,
      ...
    }:
    {
      imports = [
        ./_hardware-configuration.nix
      ];

      system.stateVersion = "25.05";

      boot.loader.systemd-boot.enable = true;
      boot.loader.grub.enable = lib.mkForce false;
      boot.loader.efi.canTouchEfiVariables = lib.mkForce false;
      boot.kernelParams = [
        "appledrm.show_notch=1"
      ];

      boot.supportedFilesystems = [ "apfs" ];
      specialisation.fairydust.configuration =
        { pkgs, ... }:
        let
          linux-fairydust = pkgs.callPackage (
            {
              stdenv,
              lib,
              fetchFromGitHub,
              buildLinux,
              linuxPackagesFor,
              _kernelPatches ? [ ],
            }:
            let
              kernel = buildLinux {
                inherit stdenv lib;
                pname = "linux-asahi-fairydust";
                version = "7.3.6";
                modDirVersion = "7.3.6";
                extraMeta.branch = "7.3";

                src = fetchFromGitHub {
                  owner = "AsahiLinux";
                  repo = "linux";
                  rev = "9a061483cf323c684afd3a23aa2a98f978fdb939";
                  sha256 = "sha256-wBQPObg1zGzpVf3uvhugOeryaCNJT7zX4ImsK2UMyXo=";
                };

                kernelPatches = [
                  {
                    name = "Asahi config";
                    patch = null;
                    structuredExtraConfig = with lib.kernel; {
                      ARM64_16K_PAGES = yes;
                      ARM64_MEMORY_MODEL_CONTROL = yes;
                      ARM64_ACTLR_STATE = yes;
                      APPLE_WATCHDOG = yes;
                      APPLE_M1_CPU_PMU = yes;
                      HID_APPLE = module;
                      APPLE_PMGR_MISC = yes;
                      APPLE_PMGR_PWRSTATE = yes;
                    };
                    features.rust = true;
                  }
                ]
                ++ _kernelPatches;
              };
            in
            lib.recurseIntoAttrs (linuxPackagesFor kernel)
          ) { _kernelPatches = config.boot.kernelPatches; };
        in
        {
          system.nixos.tags = [ "fairydust" ];
          boot.kernelPackages = lib.mkForce linux-fairydust;
        };

      hardware.asahi = {
        peripheralFirmwareDirectory = fetchTarball {
          url = "https://files.catbox.moe/xmujnw.xz";
          name = "firmware";
          sha256 = "sha256:1hhklc3m99l2xdqxl6imqkhihwpc18qrr2hddnxyfqa77xa906jr";
        };
        extractPeripheralFirmware = true;
      };
      hardware.sensor.iio.enable = true;

      zramSwap = {
        enable = true;
        memoryPercent = 50;
        algorithm = "zstd";
      };

      services.udev.extraRules = ''KERNEL=="macsmc-battery", SUBSYSTEM=="power_supply", ATTR{charge_control_end_threshold}="90", ATTR{charge_control_start_threshold}="70"'';
      services.tuned.enable = true;

      nix.settings.max-jobs = 2;

      services.gnome.gnome-keyring.enable = true;
    };
}
