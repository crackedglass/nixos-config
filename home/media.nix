{
  ...
}:

{
  # ================= Видео =================
  # mpv: основной видеоплеер (штатный GNOME Showtime остаётся для файлов).
  programs.mpv = {
    enable = true;
    config = {
      hwdec = "auto-safe"; # VAAPI на iGPU — меньше нагрузки на CPU и батарею
      # keep-open = "yes"; # не закрывать окно после конца файла
    };
  };
}
