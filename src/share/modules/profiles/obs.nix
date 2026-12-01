{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.profiles.obs;
in
{
  options.profiles.obs.enable = lib.mkEnableOption "OBS Studio";

  config = lib.mkIf cfg.enable {
    programs.obs-studio = {
      enable = true;
      enableVirtualCamera = true;
      plugins =
        with pkgs.obs-studio-plugins;
        [
          obs-vaapi
          obs-pipewire-audio-capture
          obs-source-record
        ]
        ++ lib.optional (config.profiles.desktop.type == "wayland") wlrobs;
    };
  };
}
