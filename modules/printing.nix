{
  pkgs,
  ...
}:

{
  # Печать: CUPS + универсальные драйверы; avahi — автопоиск сетевых принтеров
  # и резолв *.local-имён.
  services.printing.enable = true;
  services.printing.drivers = [ pkgs.gutenprint ];
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };
}
