{
  pkgs,
  lib,
  ...
}:

{
  # ================= Тема gruvbox =================
  gtk = {
    enable = true;
    theme = {
      name = "Gruvbox-Dark";
      package = pkgs.gruvbox-dark-gtk;
    };
  };

  # Alacritty — терминал по умолчанию (читается xdg-terminal-exec / GNOME)
  xdg.mimeApps.enable = true;
  xdg.mimeApps.defaultApplications."x-scheme-handler/terminal" = [ "Alacritty.desktop" ];

  programs.firefox.enable = true;

  # ================= Настройки GNOME =================
  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      gtk-theme = "Gruvbox-Dark";
      enable-hot-corners = false;
    };

    # 14" экран с высоким DPI: дробное масштабирование
    "org/gnome/mutter" = {
      experimental-features = [ "scale-monitor-framebuffer" ];
    };

    "org/gnome/desktop/session".idle-delay = lib.hm.gvariant.mkUint32 300; # гасить экран через 5 мин

    "org/gnome/settings-daemon/plugins/power" = {
      power-button-action = "suspend";
      sleep-inactive-battery-type = "suspend";
      sleep-inactive-battery-timeout = 900; # уснуть через 15 мин на батарее
      sleep-inactive-ac-type = "nothing";
    };

    "org/gnome/settings-daemon/plugins/color" = {
      night-light-enabled = true;
      night-light-schedule-automatic = true;
    };

    "org/gnome/shell".favorite-apps = [
      "firefox.desktop"
      "org.gnome.Nautilus.desktop"
      "org.gnome.Settings.desktop"
    ];
  };
}
