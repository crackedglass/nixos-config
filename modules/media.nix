{
  pkgs,
  ...
}:

{
  # Кодеки GStreamer: встроенные плееры (Showtime), превью Nautilus и пр. играют
  # любые форматы «из коробки», как в macOS. mpv играет всё и без них (ffmpeg).
  environment.systemPackages = with pkgs; [
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-bad # с GStreamer 1.28 сюда переехало и VA-API (аппаратное декодирование на iGPU); отдельный gst-vaapi удалён
    gst_all_1.gst-plugins-ugly
    gst_all_1.gst-libav # ffmpeg-плагин: почти все форматы
  ];
  environment.variables.GST_PLUGIN_PATH = "/run/current-system/sw/lib/gstreamer-1.0/";
}
