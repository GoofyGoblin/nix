{ config, lib, pkgs, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "hyprland-btw";   
  networking.networkmanager.enable = true;

  time.timeZone = "Asia/Ho_Chi_Minh";

  services.getty.autologinUser = "winter";

  programs.hyprland = { 
	enable = true;
	xwayland.enable = true;
  };

  users.users.winter = {
	isNormalUser = true;
	extraGroups = [ "wheel" ];
	packages = with pkgs; [
		tree
	];
  };

#  services.pipewire = {
#    enable = true;
#    pulse.enable = true;
#  };

  services.libinput.enable = true;

  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [
    vim     
    wget
    neovim
    git
    kitty
    foot
    waybar
    swaybg
  ];
  
  nix.settings.experimental-features = ["nix-command" "flakes"];  

  system.stateVersion = "25.05";

}

