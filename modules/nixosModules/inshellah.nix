{ inputs, ... }: {
	flake.nixosModules.inshellah = {
		imports = [
			inputs.inshellah.nixosModules.default
		];
		programs.inshellah.enable = true;
	};
}
