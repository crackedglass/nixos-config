{
  ...
}:

{
  imports = [
    ./home/packages.nix
    ./home/editors.nix
    ./home/shell.nix
    ./home/git.nix
    ./home/desktop.nix
    ./home/media.nix
  ];

  home.username = "user"; # TODO: логин
  home.homeDirectory = "/home/user"; # TODO
  home.stateVersion = "25.11"; # НЕ менять после первой установки
}
