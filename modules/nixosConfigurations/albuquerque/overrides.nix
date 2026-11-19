{
  flake.nixosModules.albuquerque =
    { lib, ... }:
    lib.mapAttrsRecursive (_: v: lib.mkForce v) {
      networking.wireless.enable = false;
    };
}
