{ inputs, lib, ... }:
{
  imports = [ inputs.pipa-nixos.nixosModules.hardware ];

  nixpkgs.hostPlatform = "aarch64-linux";

  boot.loader = {
    efi.canTouchEfiVariables = lib.mkForce false;
    timeout = 3;
    systemd-boot.configurationLimit = 3;
  };
}
