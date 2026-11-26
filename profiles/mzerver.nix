{config, lib, pkgs, pkgs-unstable, inputs, ...}:

{
	home.username = "mz";
	home.homeDirectory = "/home/mz";

	nixpkgs.config.allowUnfree = true;

	imports = [
	];

	home.packages = with pkgs; [
	];

	# Let Home Manager install and manage itself.
	programs.home-manager.enable = true;
	home.stateVersion = "26.05";
}