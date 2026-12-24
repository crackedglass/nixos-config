{
  pkgs,
  ...
}:

{
  # cardwire (наследник supergfxctl, пакет и модуль уже в nixpkgs-unstable):
  # eBPF LSM возвращает -ENOENT на открытие нод dGPU -> приложения (Electron
  # и т.п.) не будят GPU из D3cold. На батарее автоматически режим integrated,
  # на сети hybrid. Интеграция с GNOME через switcheroo-DBus: правый клик по
  # приложению в лаунчере -> "Launch using Discrete Graphics Card".
  services.cardwired = {
    enable = true;
    settings = {
      battery_auto_switch = true;
      battery_auto_switch_mode = "hybrid"; # режим при возврате на сеть
      experimental_nvidia_block = true; # блок /dev/nvidiactl и пр.; надёжно при ровно 2 GPU (наш случай)
    };
  };

  # asusd: platform-профили (Quiet на батарее / Performance на сети, связанные
  # с EPP процессора), лимит заряда, глушение nvidia-powerd на батарее
  # (disable_nvidia_powerd_on_battery=true — дефолт asusd 6.x; asusdConfig
  # сознательно не переопределяем: неполный RON не десериализуется).
  services.asusd.enable = true;

  hardware.asus.battery.chargeUpto = 80; # лимит заряда 80% для здоровья АКБ

  environment.systemPackages = with pkgs; [
    asusctl # rog-control-center GUI + asusctl CLI
    powertop # диагностика: кто жрёт батарею
    # cardwire добавляется модулем services.cardwired: cardwire get / set / launch
  ];
}
