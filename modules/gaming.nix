{
  pkgs,
  ...
}:

{
  programs.steam = {
    enable = true;
    # GE-Proton: фиксы для игр, которых нет в обычном Proton. Выбирается в
    # Свойства игры -> Совместимость. proton-ge-bin = предсобранный бинарь.
    extraCompatPackages = [ pkgs.proton-ge-bin ];
  };

  # Игры под Proton по умолчанию идут на iGPU (offload). Для dGPU:
  # параметры запуска "nvidia-offload %command%" или правый клик по игре
  # в лаунчере GNOME -> "Launch using Discrete Graphics Card" (cardwire).

  environment.systemPackages = with pkgs; [
    protontricks # winetricks для конкретных игр: protontricks <appid> <verb>
  ];
}
