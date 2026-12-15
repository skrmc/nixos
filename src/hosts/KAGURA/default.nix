{ pkgs, ... }:
{
  imports = [ ./hardware-configuration.nix ];

  system.stateVersion = "25.11";

  profiles = {
    access.enable = true;
    desktop.type = "wayland";
    laptop.enable = true;
    obs.enable = true;

    dev = {
      enable = true;
      android = true;
      containers = true;
    };
  };

  hardware.graphics = {
    enable = true;
    extraPackages = [ pkgs.intel-media-driver ];
  };
}
