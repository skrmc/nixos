{
  config,
  lib,
  pkgs,
  ...
}:
{
  boot = {
    loader = {
      timeout = lib.mkDefault 0;
      systemd-boot = {
        # Lanzaboote replaces systemd-boot and inherits its configurationLimit.
        enable = !config.boot.lanzaboote.enable;
        configurationLimit = lib.mkDefault 10;
      };
      efi.canTouchEfiVariables = true;
    };
    kernelParams = [ "consoleblank=60" ];
    supportedFilesystems = [ "ntfs" ];
  };

  environment.systemPackages = lib.mkIf config.boot.lanzaboote.enable [ pkgs.sbctl ];
}
