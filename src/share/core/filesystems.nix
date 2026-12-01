let
  btrfsDevice = "/dev/disk/by-label/Linux";
  subvol = name: {
    device = btrfsDevice;
    fsType = "btrfs";
    options = [
      "subvol=${name}"
      "compress=zstd"
      "noatime"
    ];
  };
in
{
  fileSystems = {
    "/" = subvol "root";
    "/nix" = subvol "nix";
    "/home" = subvol "home";
    "/persist" = subvol "persist" // {
      neededForBoot = true;
    };

    "/boot" = {
      device = "/dev/disk/by-label/EFI";
      fsType = "vfat";
      options = [ "umask=0077" ];
    };
  };
}
