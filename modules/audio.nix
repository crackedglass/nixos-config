{
  pkgs,
  ...
}:

{
  # WiFi: NetworkManager включён в modules/base.nix; нативная интеграция в
  # GNOME Shell (меню в верхней панели) и gnome-control-center.
  # CLI из коробки: nmcli, nmtui.

  security.rtkit.enable = true; # realtime-приоритет для PipeWire
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true; # 32-битные приложения (Wine/Proton, Steam)
    pulse.enable = true; # совместимость с PulseAudio-приложениями
    # jack.enable = true; # если понадобятся JACK-приложения
  };

  # Bluetooth-панель уже входит в GNOME Settings; blueman (трей-апплет) не нужен.
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;
  # Experimental = true включает уровень батареи наушников и пр.; может быть
  # нестабильным:
  # hardware.bluetooth.settings.General.Experimental = true;

  environment.systemPackages = [
    pkgs.pavucontrol # тонкая настройка звука по приложениям/устройствам
  ];
}
