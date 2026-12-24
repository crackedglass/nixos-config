# ВНИМАНИЕ: это шаблон-заглушка!
# Настоящий файл сгенерируй на ноутбуке из live-usb:
#   sudo nixos-generate-config --dir /tmp/gen
#   cp /tmp/gen/hardware-configuration.nix /etc/nixos/   (или в этот каталог)
# UUID-ы дисков и модули ядра уникальны для твоей машины.
{
  config,
  lib,
  pkgs,
  modulesPath,
  ...
}:

{
  imports = [ (modulesPath + "/installer/scan/not-detected.nix") ];

  boot.initrd.availableKernelModules = [
    "nvme"
    "xhci_pci"
    "thunderbolt"
    "usb_storage"
    "sd_mod"
  ];
  boot.initrd.kernelModules = [ ];
  boot.kernelModules = [ "kvm-amd" ];
  boot.extraModulePackages = [ ];

  # TODO: замени на свои UUID (blkid / lsblk -f)
  fileSystems."/" = {
    device = "/dev/disk/by-uuid/CHANGE_ME_ROOT";
    fsType = "ext4";
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/CHANGE_ME_BOOT";
    fsType = "vfat";
    options = [
      "fmask=0077"
      "dmask=0077"
    ];
  };

  swapDevices = [ ];

  networking.useDHCP = lib.mkDefault true;
  nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
  hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
}
