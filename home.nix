{ configs, pkgs, ...}:

{
	home.username = "winter";
	home.homeDirectory = "/home/winter";
	home.stateVersion = "25.05";
	programs.bash = {
		enable = true;
		shellAliases = {
			btw = "echo i use hyprland btw";
		};
	};
}
