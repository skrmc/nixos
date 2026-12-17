{ user, ... }:
{
  imports = [ ./hardware-configuration.nix ];

  system.stateVersion = "26.11";
  console.font = "latarcyrheb-sun32";

  profiles = {
    access.enable = true;
    desktop.type = "wayland";

    dev = {
      enable = true;
      android = true;
    };
  };

  home-manager.users.${user}.xdg.configFile."niri/outputs.kdl".text = ''
    output "DSI-1" {
      scale 2
      transform "270"
    }
  '';
}
