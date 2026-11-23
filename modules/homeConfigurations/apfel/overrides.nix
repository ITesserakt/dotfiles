{
  flake.homeModules.apfel = { lib, pkgs, ... }: {
    stylix.targets.zen-browser.profileNames = [ "bdnewxxm.Default (twilight)" ];
    stylix.targets.zen-browser.enable = false;

    programs.kitty.settings.background_blur = 40;
    programs.kitty.settings.macos_option_as_alt = "both";
    programs.kitty.settings.shell = ''${lib.getExe pkgs.fish}'';
    
    programs.git.settings.user = {
      name = "ITesserakt";
      email = "potryas85@mail.ru";
    };

    programs.eza.enableNushellIntegration = true;

    stylix.icons.enable = lib.mkForce false;
    stylix.targets.zed.fonts.override.monospace.name = "Monaspace Krypton Frozen";
    programs.zed-editor.userSettings.buffer_font_size = lib.mkForce 13;

    programs.omnivm.settings = {
      appearance.mode = "automatic";
      appearance.tabRailAppIcons = false;

      borders.enabled = false;
      clipboard.historyEnabled = false;

      focus = {
        followsMouse = false;
        raiseOnMouseFocus = false;
        moveMouseToFocusedWindow = false;
      };

      gaps.size = 8.0;
      gaps.fullscreenUsesOuterGaps = false;

      general = {
        animationSpeed = 1.0;
        animationsEnabled = true;
        defaultLayoutType = "niri";
        hotkeysEnabled = true;
        ipcEnabled = false;
        updateChecksEnabled = false;
      };

      island.enabled = false;
      mouseWarp.enabled = true;

      niri = {
        allowOverscroll = false;
        centerFocusedColumn = "onOverflow";
        defaultContainerPrimarySpan = 0.6;
        edgeGaps = true;
        infiniteLoop = false;
      };

      overview = {
        enabled = true;
        zoom = 0.5;
      };

      quakeTerminal.enabled = false;
    };
  };
}
