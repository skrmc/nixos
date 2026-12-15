{ user, ... }:
{
  imports = [ ./hardware-configuration.nix ];

  system.stateVersion = "26.11";
  console.font = "latarcyrheb-sun32";

  profiles = {
    personal.enable = true;
    desktop.type = "wayland";
  };

  home-manager.users.${user}.xdg.configFile."niri/outputs.kdl".text = ''
    output "DSI-1" {
      scale 2
      transform "270"
    }
  '';
}
