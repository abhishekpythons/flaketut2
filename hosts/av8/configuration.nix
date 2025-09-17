{ config, lib, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];
  nixpkgs.config.allowUnfree = true;
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "av8";
  networking.networkmanager.enable = true; 

  time.timeZone = "Asia/kolkata";

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  users.users.iav8 = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    packages = with pkgs; [
    ];
  };

  security.sudo.extraRules = [{
    users = ["iav8"];
    commands = [{ command = "ALL";
    options = ["NOPASSWD"];
    }];
  }];

  programs.firefox.enable = true;
  environment.systemPackages = with pkgs; [
    vim
    wget
    git 
    curl
  ];


programs.hyprland.enable = true;

programs.java = {
      enable = true;
    };

services.greetd = {
  enable = true;
  settings = {
    default_session = {
      command = "${pkgs.greetd.tuigreet}/bin/tuigreet --time --user-menu --cmd Hyprland";
      user = "greeter";
    };
  };
};

services.xserver.enable = true;
xdg.portal.enable = true;
xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-hyprland ];

  programs.nix-ld.enable = true;
  services.openssh.enable = true;
  services.openssh.settings.PasswordAuthentication = false;
  services.openssh.settings.KbdInteractiveAuthentication = false;

  nix.settings.trusted-users = ["iav8" "root"];

  system.stateVersion = "25.05"; # Did you read the comment?

}

