{
  config,
  ...
}:

{
  services.xserver.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ]; # драйвер выбирается по этому списку

  hardware.graphics = {
    enable = true;
    enable32Bit = true; # Steam / 32-битные приложения
  };

  hardware.nvidia = {
    modesetting.enable = true; # обязательно для Wayland
    open = true; # RTX 5060 (Blackwell) работает ТОЛЬКО на open-модулях
    package = config.boot.kernelPackages.nvidiaPackages.stable; # для Blackwell нужен >= 570

    prime = {
      # TODO: свои BusID! После загрузки live-usb:
      #   lspci -nn | grep -Ei 'vga|3d|display'
      # формат "PCI:bus:device:function", без домена "0000:"
      amdgpuBusId = "PCI:5:0:0";
      nvidiaBusId = "PCI:1:0:0";

      # offload.enable и скрипт nvidia-offload (<app>) common-gpu-nvidia
      # ставит сам (в специализации battery-saver обе вещи корректно выключаются)
    };

    # Сервисы nvidia-suspend/resume/hibernate
    powerManagement.enable = true;
    # finegrained (NVreg_DynamicPowerManagement=0x02) СОЗНАТЕЛЬНО выключен:
    # на Ampere+ RTD3 включён по умолчанию (0x03 == fine-grained), а сон
    # охраняет cardwire (блокирует будящие GPU приложения). RTD3 и cardwire
    # работают вместе; hard-off остаётся в специализации battery-saver.
    powerManagement.finegrained = false;

    dynamicBoost.enable = true; # nvidia-powerd; asusd глушит его на батарее

    # ГЛАВНОЕ: boot-запись "battery-saver" — nvidia*/nouveau вычеркнуты из ядра,
    # NVIDIA PCI-устройства удалены через udev -> dGPU потребляет ~0 Вт.
    # Выбирай её в меню systemd-boot, когда работаешь от батареи.
    primeBatterySaverSpecialisation = true;
  };
}
