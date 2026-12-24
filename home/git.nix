{
  ...
}:

{
  # GitHub CLI (hm-модуль включает git credential helper для github.com)
  programs.gh.enable = true;

  # GitLab CLI
  programs.glab.enable = true;

  programs.git = {
    enable = true;
    # TODO: имя и почта
    userName = "Your Name";
    userEmail = "you@example.com";
    extraConfig = {
      init.defaultBranch = "main";
      core.editor = "hx";
    };
  };
}
