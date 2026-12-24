{
  pkgs,
  ...
}:

{
  nixpkgs.config.allowUnfree = true; # драйвер NVIDIA + firmware
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Свежее ядро: Krackan Point и asus-armoury (asusctl) требуют нового ядра
  boot.kernelPackages = pkgs.linuxPackages_latest;
  # Опционально, если замеры покажут пользу (может влиять на стабильность):
  # boot.kernelParams = [ "pcie_aspm.policy=powersupersave" "mem_sleep_default=deep" ];

  networking.hostName = "ga450km";
  networking.networkmanager.enable = true;

  time.timeZone = "Europe/Moscow"; # TODO: свой часовой пояс
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.supportedLocales = [
    "en_US.UTF-8/UTF-8"
    "ru_RU.UTF-8/UTF-8"
  ];

  users.users.user = { # TODO: логин (синхронно с flake.nix и home.nix)
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "docker" # docker без sudo; группа = root-эквивалент, ок для личного ноута
    ];
    shell = pkgs.zsh;
  };
  programs.zsh.enable = true;

  zramSwap.enable = true;

  hardware.enableAllFirmware = true; # wifi/	bt-модули свежих платформ

  # Обновления прошивки (UEFI/EC/SSD/touchpad) через GNOME Software / CLI fwupdmgr.
  services.fwupd.enable = true;
}
