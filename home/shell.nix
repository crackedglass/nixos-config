{
  ...
}:

{
  # Yazi: TUI-файловый менеджер; zsh-интеграция даёт команду y — при выходе
  # zsh переходит в директорию, где закрылся yazi
  programs.yazi = {
    enable = true;
    enableZshIntegration = true;
  };

  # Alacritty + gruvbox dark; JetBrainsMono Nerd Font для глифов CLI-агентов
  programs.alacritty = {
    enable = true;
    settings = {
      font.normal.family = "JetBrainsMono Nerd Font";
      colors = {
        primary = {
          background = "0x282828";
          foreground = "0xebdbb2";
        };
        normal = {
          black = "0x282828";
          red = "0xcc241d";
          green = "0x98971a";
          yellow = "0xd79921";
          blue = "0x458588";
          magenta = "0xb16286";
          cyan = "0x689d6a";
          white = "0xa89984";
        };
        bright = {
          black = "0x928374";
          red = "0xfb4934";
          green = "0xb8bb26";
          yellow = "0xfabd2f";
          blue = "0x83a598";
          magenta = "0xd3869b";
          cyan = "0x8ec07c";
          white = "0xebdbb2";
        };
      };
    };
  };

  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    oh-my-zsh = {
      enable = true;
      plugins = [
        "git"
        "colored-man-pages"
      ];
      # theme не задаём — дефолт robbyrussell
    };
    shellAliases = {
      ll = "ls -la";
      # проверка, что dGPU спит (nvidia-smi будит GPU — не использовать для проверки!)
      dgpu = "cat /sys/bus/pci/devices/*/power/runtime_status | sort | uniq -c; cardwire get";
    };
    history = {
      size = 10000;
      path = "$HOME/.zsh_history";
    };
  };
}
