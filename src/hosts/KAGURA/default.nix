{ pkgs, ... }:
{
  imports = [ ./hardware-configuration.nix ];

  system.stateVersion = "25.11";

  profiles = {
    personal.enable = true;
    development.enable = true;
    container.enable = true;
    android.enable = true;
    laptop.enable = true;
    obs.enable = true;
    desktop.type = "wayland";
  };

  hardware.graphics = {
    enable = true;
    extraPackages = [ pkgs.intel-media-driver ];
  };
}
