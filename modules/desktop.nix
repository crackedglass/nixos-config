{
  pkgs,
  ...
}:

{
  # GNOME (Wayland): gdm.wayland больше не задаётся — с GNOME 50 опция не
  # имеет эффекта (Wayland всегда)
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # Firefox включён в home/desktop.nix (programs.firefox.enable) — здесь НЕ дублировать.
  # Файловый менеджер (nautilus), просмотр фото (loupe) и видео (showtime)
  # уже входят в модуль services.desktopManager.gnome.

  # ================= Терминал по умолчанию =================
  # xdg-terminal-exec: стандарт freedesktop; GNOME 47+ запускает «терминал по
  # умолчанию» через него. Сам выбор задаётся в mimeapps (home/desktop.nix).
  xdg.terminal-exec.enable = true;

  # «Открыть в терминале» в контекстном меню Nautilus -> alacritty
  programs.nautilus-open-any-terminal = {
    enable = true;
    terminal = "alacritty";
  };

  # alacritty — VTE-терминал: открываться в текущей директории Nautilus
  programs.zsh.vteIntegration = true;

  # ================= Flatpak / Почта =================
  # Flatpak + GNOME Software (уже идёт с GNOME-модулем) = «магазин приложений».
  services.flatpak.enable = true;
  # Разово импортировать Flathub после первого nixos-rebuild:
  #   flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

  programs.thunderbird.enable = true; # почта/календарь; аналога Mail в GNOME нет

  # ================= Шрифты =================
  # Nerd Fonts: глифы/иконки для терминала и CLI-агентов. Семейство в приложениях
  # называется "JetBrainsMono Nerd Font", "FiraCode Nerd Font", "MesloLGS Nerd Font".
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    nerd-fonts.fira-code
    nerd-fonts.meslo-lg
  ];

  environment.systemPackages = with pkgs; [
    gnome-tweaks
    sushi # Quick Look: превью файла по пробелу в Nautilus (бывш. gnome-sushi)
    gnome-notes # Заметки, аналог Notes в macOS (бинарь bijiben)
  ];
}
