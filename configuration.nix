{
  ...
}:

{
  imports = [
    ./modules/base.nix
    ./modules/graphics.nix
    ./modules/asus.nix
    ./modules/desktop.nix
    ./modules/audio.nix
    ./modules/media.nix
    ./modules/printing.nix
    ./modules/gaming.nix
    ./modules/docker.nix
  ];

  system.stateVersion = "25.11"; # НЕ менять после первой установки
}
