{
  pkgs,
  ...
}:

{
  home.packages = with pkgs; [
    btop
    wl-clipboard

    # ================= Dev-инструменты =================
    lazygit
    lazydocker # TUI для docker/compose
    # git ставится программой programs.git (git.nix)
    gnumake # make
    gcc # даёт и gcc, и g++
    rustup # после первого входа: rustup default stable
    python3
    go
    nodejs # node, npm, npx; LTS (сейчас 24)
    jdk_headless # OpenJDK (headless, без GUI-зависимостей)
    gradle # в проектах использовать ./gradlew — версия из wrapper
    maven

    # ================= LSP + форматтеры =================
    rust-analyzer # rustfmt приходит из тулчейна rustup
    pyright
    ruff # линтер + форматтер python (LSP: ruff server)
    gopls # gofmt уже в тулчейне go
    jdt-language-server # бинарь jdtls; java форматит сам
    nil # Nix LSP
    nixfmt-rfc-style # бинарь nixfmt (официальный RFC-стиль)
    marksman # markdown LSP
    taplo # TOML LSP + форматтер
    vscode-langservers-extracted # json/html/css LSP
    yaml-language-server
    prettier # форматтер json/yaml/markdown

    cloudflared # Cloudflare CLI: туннели, dns, access

    # ================= AI-агенты (CLI) =================
    herdr
    claude-code
    qwen-code # бинарь: qwen
    opencode
    codex
    openspec # spec-driven development: openspec init в репо; работает с claude-code/codex и пр.

    # ================= Приложения =================
    obsidian # заметки/база знаний на локальных Markdown-файлах
  ];

  home.sessionPath = [ "$HOME/.cargo/bin" ]; # бинари из rustup / cargo install
  home.sessionVariables = {
    EDITOR = "hx"; # helix — редактор по умолчанию
    VISUAL = "hx";
  };
}
