{
  pkgs,
  ...
}:

{
  # GitHub CLI (hm-модуль включает git credential helper для github.com)
  programs.gh.enable = true;

  # GitLab CLI: hm-модуль glab удалён из home-manager (upstream не поддерживает
  # смешение декларативной и stateful-конфигурации) — ставим пакетом
  home.packages = [ pkgs.glab ];

  programs.git = {
    enable = true;
    # TODO: имя и почта
    settings = {
      user = {
        name = "Your Name";
        email = "you@example.com";
      };
      init.defaultBranch = "main";
      core.editor = "hx";
    };
  };
}
