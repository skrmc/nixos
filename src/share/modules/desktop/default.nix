{
  config,
  lib,
  pkgs,
  user,
  ...
}:
let
  cfg = config.profiles.desktop;
in
{
  imports = [
    ./wayland
    ./xserver
    ./i18n.nix
  ];

  options.profiles.desktop = {
    type = lib.mkOption {
      type = lib.types.nullOr (
        lib.types.enum [
          "xserver"
          "wayland"
        ]
      );
      default = null;
      description = "Desktop session type to configure.";
    };

    terminal = lib.mkOption {
      type = lib.types.str;
      description = "Default terminal emulator; each session type sets its own default.";
    };
  };

  config = lib.mkIf (cfg.type != null) {
    environment.sessionVariables.TERMINAL = cfg.terminal;

    security = {
      rtkit.enable = true;
      soteria.enable = true;
    };

    # Hosts without Bluetooth hardware (e.g. VMs) can turn this off.
    hardware.bluetooth.enable = lib.mkDefault true;

    services = {
      blueman.enable = config.hardware.bluetooth.enable;
      flatpak.enable = true;
      gvfs.enable = true;
      pipewire = {
        enable = true;
        alsa.enable = true;
        pulse.enable = true;
      };
      udisks2.enable = true;
    };

    programs = {
      appimage = {
        enable = true;
        binfmt = true;
      };
      localsend.enable = true;
      nautilus-open-any-terminal = {
        enable = true;
        inherit (cfg) terminal;
      };
    };

    home-manager.users.${user} = {
      home.packages = with pkgs; [
        brightnessctl
        playerctl
        xdg-utils

        nautilus
        pavucontrol

        google-chrome
        obsidian
        vscode
      ];

      xdg = {
        dataFile = {
          "sounds/detach.wav".source = ./assets/sounds/detach.wav;
          "sounds/attach.wav".source = ./assets/sounds/attach.wav;
        };
        userDirs = {
          enable = true;
          createDirectories = true;
        };
      };
    };
  };
}
