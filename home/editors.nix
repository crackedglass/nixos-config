{
  ...
}:

{
  # Helix: редактор по умолчанию (EDITOR/VISUAL в packages.nix)
  programs.helix = {
    enable = true;
    settings.theme = "gruvbox";
    # Серверы из встроенного списка helix подхватываются по PATH; здесь
    # только переопределения.
    languages = {
      language-server.ruff = {
        command = "ruff";
        args = [ "server" ];
      };
      language = [
        { name = "rust"; auto-format = true; } # rustfmt из тулчейна rustup
        {
          name = "python";
          language-servers = [ "pyright" "ruff" ];
          formatter = {
            command = "ruff";
            args = [ "format" "-" ];
          };
          auto-format = true;
        }
        { name = "go"; auto-format = true; } # gofmt из тулчейна
        { name = "java"; auto-format = true; } # форматит jdtls
        {
          name = "nix";
          formatter.command = "nixfmt";
          auto-format = true;
        }
        { name = "toml"; auto-format = true; } # format делает taplo
        {
          name = "json";
          formatter = {
            command = "prettier";
            args = [ "--parser" "json" ];
          };
          auto-format = true;
        }
        {
          name = "yaml";
          formatter = {
            command = "prettier";
            args = [ "--parser" "yaml" ];
          };
          auto-format = true;
        }
        {
          name = "markdown";
          formatter = {
            command = "prettier";
            args = [ "--parser" "markdown" ];
          };
          auto-format = true;
        }
      ];
    };
  };

  # Zed: GUI-редактор кода. Расширения ставятся из UI: Zed -> Extensions.
  programs.zed-editor = {
    enable = true;
    userSettings = {
      theme = {
        mode = "dark";
        dark = "Gruvbox Dark";
        light = "Gruvbox Light";
      };
    };
  };
}
