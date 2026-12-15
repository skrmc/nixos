{
  config,
  lib,
  pkgs,
  user,
  ...
}:
let
  cfg = config.profiles.dev;
in
{
  options.profiles.dev = {
    enable = lib.mkEnableOption "the base development toolchain";
    android = lib.mkEnableOption "Android tools";
    containers = lib.mkEnableOption "Podman and Docker Compose";
  };

  config = lib.mkMerge [
    (lib.mkIf cfg.enable {
      home-manager.users.${user}.home.packages = with pkgs; [
        gcc
        gdb
        gitui
        gnumake
        go
        sqlc
        (fenix.complete.withComponents [
          "cargo"
          "clippy"
          "rust-analyzer"
          "rust-src"
          "rustc"
          "rustfmt"
        ])
      ];
    })

    (lib.mkIf cfg.containers {
      environment.systemPackages = [ pkgs.docker-compose ];

      virtualisation.podman = {
        enable = true;
        dockerCompat = true;
        defaultNetwork.settings.dns_enabled = true;
      };
    })

    (lib.mkIf cfg.android {
      environment.systemPackages = [ pkgs.android-tools ];
    })
  ];
}
