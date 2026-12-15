{
  imports = [ ./hardware-configuration.nix ];

  system.stateVersion = "25.11";

  profiles = {
    access.enable = true;
    nvidia.enable = true;
    dev.containers = true;
  };

  services.logind.settings.Login.HandleLidSwitch = "ignore";
}
