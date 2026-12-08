{
  outputs =
    { self, ... }@args:
    let
      inputs = import ./.tack { overrides = args.tackOverrides or {}; };
    in
    inputs.flake-parts.lib.mkFlake { inputs = args // inputs; } (inputs.import-tree ./modules);
}
