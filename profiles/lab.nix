{config, lib, pkgs, inputs, ...}:

{
	home.username = "mz";
	home.homeDirectory = "/home/mz";

	targets.genericLinux = {
		enable = true;

		nixGL = {
			packages = inputs.nixgl.packages;
			defaultWrapper = "mesa";
			installScripts = ["mesa"];
			vulkan.enable = true;
		};
	};

	nixpkgs.config.allowUnfree = true;

	imports = [
		../modules/themes/themes.nix
		../modules/waybar/waybar.nix
	];

	home.packages = with pkgs; [
		corefonts
		google-fonts
	];
	
	# Let Home Manager install and manage itself.
	programs.home-manager.enable = true;
	home.stateVersion = "25.05";
}