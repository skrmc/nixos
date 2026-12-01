{ lib, pkgs, ... }:
{
  imports = [ ./hardware-configuration.nix ];

  system.stateVersion = "25.11";

  profiles = {
    personal.enable = true;
    development.enable = true;
    container.enable = true;
    virtualization.enable = true;
    android.enable = true;
    nvidia.enable = true;
    obs.enable = true;
    desktop.type = "wayland";
    laptop = {
      enable = true;
      # IdeaPad conservation mode: STOP=1 turns it on; START is not supported.
      chargeThreshold = {
        start = null;
        stop = 1;
      };
    };
  };

  boot.lanzaboote = {
    enable = true;
    pkiBundle = "/var/lib/sbctl";
    autoGenerateKeys.enable = true;
    autoEnrollKeys.enable = true;
  };

  programs = {
    obs-studio.package = pkgs.obs-studio.override { cudaSupport = true; };
    steam.enable = true;
  };

  systemd.services.rfkill-unblock = {
    description = "Unblock rfkill at boot";
    wantedBy = [ "multi-user.target" ];
    before = [ "iwd.service" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${lib.getExe' pkgs.util-linux "rfkill"} unblock all";
    };
  };
}
