{
  flake.nixosModules.albuquerque =
    { lib, ... }:
    lib.mapAttrsRecursive (_: v: lib.mkDefault v) {
      networking.wireless.enable = false;
    };
}
