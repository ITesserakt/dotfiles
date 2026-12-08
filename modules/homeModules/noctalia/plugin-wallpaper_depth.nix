{ self, inputs, ... }: {
  flake.homeModules.noctalia_wallpaper-depth =
    { pkgs, ... }:
    self.meta.mkNoctaliaPlugin {
      name = "wallpaper_depth";
      extraDataFiles =
        let
          modelRevision = "4472b7362082ad9968fee890ca0f1e5aca36b93d";

          modelSha256Drv = pkgs.runCommand "depth-anything-v2-small_sha256" {
            nativeBuildInputs = [ pkgs.coreutils ];
          } "sha256sum -z ${model} | head -c 64 > $out";
          modelSha256 = builtins.readFile modelSha256Drv;

          model = inputs.depth-anything-v2-small;

          modelSizeDrv = pkgs.runCommand "depth-anything-v2-small_size" {
            nativeBuildInputs = [ pkgs.busybox ];
          } "stat -c %s ${model} > $out";
          modelSize = builtins.fromJSON (builtins.readFile modelSizeDrv);

          python = pkgs.python314.withPackages (
            p: with p; [
              numpy
              onnxruntime
              pillow
            ]
          );
          toJson = (pkgs.formats.json { }).generate;
        in
        {
          "models/depth-anything-v2-small/model.onnx".source = model;
          "runtime/.venv".source = python;
          "setup-operation.json".source = toJson "setup-operation.json" {
            inherit modelRevision modelSize;
            finishedAt = self.lastModified;
            state = "ready";
          };
          "setup.json".source = toJson "setup.json" {
            inherit modelRevision modelSize modelSha256;
            ready = true;
          };
        };
    };
}
