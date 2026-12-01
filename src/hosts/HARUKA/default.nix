{
  lib,
  pkgs,
  user,
  ...
}:
let
  dpi = 168;
in
{
  imports = [ ./hardware-configuration.nix ];

  system.stateVersion = "25.11";

  profiles = {
    personal.enable = true;
    development.enable = true;
    container.enable = true;
    desktop.type = "xserver";
  };

  home-manager.users.${user} = {
    xresources.properties."Xft.dpi" = dpi;
    xsession.windowManager.i3.config.startup = [
      {
        command = "${lib.getExe' pkgs.procps "pgrep"} -u ${user} -x spice-vdagent >/dev/null || ${lib.getExe' pkgs.spice-vdagent "spice-vdagent"}";
        notification = false;
      }
    ];
  };

  # VM: no Bluetooth hardware.
  hardware = {
    graphics.enable = true;
    bluetooth.enable = false;
  };

  services = {
    spice-vdagentd.enable = true;
    xserver.dpi = dpi;
    libinput = {
      mouse = {
        naturalScrolling = true;
        horizontalScrolling = false;
      };
      touchpad = {
        naturalScrolling = true;
        horizontalScrolling = false;
      };
    };
  };
}
