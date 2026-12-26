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

    # Playwright: браузерная автоматизация (CLI `playwright` + библиотека для
    # Node). Браузеры (chromium/firefox/webkit/ffmpeg) берутся из nixpkgs —
    # обёртка сама задаёт PLAYWRIGHT_BROWSERS_PATH, так что `playwright
    # install` не нужен. Python-биндинги: python3Packages.playwright
    # (браузеры те же: PLAYWRIGHT_BROWSERS_PATH = "${pkgs.playwright.browsers}").
    playwright-test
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
    # MCP-сервер браузерной автоматизации: браузеры из nixpkgs уже вшиты в обёртку.
    # Подключить к Claude Code: claude mcp add playwright -- playwright-mcp
    playwright-mcp

    # ================= Приложения =================
    obsidian # заметки/база знаний на локальных Markdown-файлах

    # Офисный пакет ArtCraft (getartcraft.com): нативные Rust-приложения,
    # открывают MS-форматы напрямую (без Wine/Proton). Общие шрифты и локали
    # набора (craft-fonts/craft-i18n) уже вшиты в каждый пакет.
    wordcraft # текстовый процессор: DOCX, ODT, RTF
    deckcraft # презентации: PPTX
    gridcraft # таблицы: XLSX, CSV, TSV
    lightcraft # фотокаталог и проявка RAW (аналог Lightroom)
    photocraft # растровый редактор со слоями: PSD/PSB (аналог Photoshop)

    # Blender: viewport (EEVEE) работает на GPU и так. Рендер Cycles на RTX 5060
    # через OptiX требует CUDA-сборки (по умолчанию в nixpkgs выключена) —
    # тяжёлая пересборка и большой CUDA-closure. Включай, если нужен GPU-рендер:
    # (blender.override { cudaSupport = true; })
    blender
  ];

  home.sessionPath = [ "$HOME/.cargo/bin" ]; # бинари из rustup / cargo install
  home.sessionVariables = {
    EDITOR = "hx"; # helix — редактор по умолчанию
    VISUAL = "hx";
  };
}
