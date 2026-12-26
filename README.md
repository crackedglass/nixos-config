# nixos-config

NixOS-конфигурация для ноутбука **ASUS GA605KM** (Ryzen AI 7 350 «Krackan Point» + RTX 5060 Laptop «Blackwell»):

- GNOME (Wayland) + GDM
- NVIDIA open-модули (для Blackwell обязателен `open = true`), PRIME offload
- **dGPU полностью выключается на батарее**: специализация загрузки `battery-saver` (~0 Вт) + cardwire, не дающий приложениям будить GPU
- asusd: профили Quiet/Performance, лимит заряда АКБ 80%
- home-manager: helix, zsh, dev-инструменты, AI-агенты
- PipeWire, Steam + GE-Proton, Docker, Flatpak, печать, Bluetooth, fwupd

Входы flake: `nixpkgs-unstable`, `nixos-hardware` (набор common-модулей AMD/NVIDIA/laptop), `home-manager`.

## Структура

```
flake.nix                  # вход: nixosConfigurations.ga605km
configuration.nix          # импорт системных модулей + stateVersion
modules/
  base.nix                 # boot, ядро, сеть, кардридер SD Express, локали, пользователь, zram, firmware
  graphics.nix             # NVIDIA: PRIME, powerManagement, battery-saver
  asus.nix                 # cardwire, asusd, лимит заряда
  desktop.nix              # GNOME, терминал по умолчанию, Flatpak, шрифты
  audio.nix                # PipeWire, Bluetooth
  media.nix                # кодеки GStreamer
  printing.nix             # CUPS + avahi
  gaming.nix               # Steam, GE-Proton, protontricks
  docker.nix               # Docker
home.nix                   # вход home-manager
home/
  packages.nix             # CLI-пакеты + session vars
  editors.nix              # Helix + Zed
  shell.nix                # zsh, alacritty, yazi
  git.nix                  # git, gh, glab
  desktop.nix              # тема gruvbox, mimeapps, Firefox, dconf GNOME
  media.nix                # mpv
hardware-configuration.nix # РАЗМЕТКА ДИСКА — генерируется на машине, в репо заглушка
```

## Чек-лист перед установкой

В конфиге оставлены `TODO` — правь их в клоне **до** `nixos-install`:

| Что | Где |
|-----|-----|
| Логин (`user` → свой, в 3 местах) | `modules/base.nix` (`users.users.user`), `flake.nix` (`home-manager.users.user`), `home.nix` (`home.username`, `home.homeDirectory`) |
| Часовой пояс | `modules/base.nix` (`time.timeZone`) |
| Имя и почта git | `home/git.nix` (`userName`, `userEmail`) |
| BusID видеокарт | `modules/graphics.nix` (`amdgpuBusId`, `nvidiaBusId`) |
| Разметка диска (UUID) | `hardware-configuration.nix` — заменяется сгенерированным файлом |

## Установка с live-usb

Важно: нужен свежий ISO (NixOS 25.11 или unstable) — ядру нужно видеть новые wifi/дисковые контроллеры этого железа. Подойдёт graphical ISO.

1. Загрузись с ISO (wifi поднимется в меню GNOME: NetworkManager).

2. Разметь диск, который собирается использовать конфиг: корень `ext4`, ESP `vfat` (пример для `/dev/nvme0n1` — подставь свой диск, все данные на нём будут стёрты):

   ```
   sudo parted /dev/nvme0n1 -- mklabel gpt
   sudo parted /dev/nvme0n1 -- mkpart ESP fat32 1MiB 1GiB
   sudo parted /dev/nvme0n1 -- set 1 esp on
   sudo parted /dev/nvme0n1 -- mkpart primary 1GiB 100%
   sudo mkfs.fat -F 32 /dev/nvme0n1p1
   sudo mkfs.ext4 /dev/nvme0n1p2
   sudo mount /dev/nvme0n1p2 /mnt
   sudo mkdir -p /mnt/boot
   sudo mount /dev/nvme0n1p1 /mnt/boot
   ```

3. Узнай BusID видеокарт (пригодится для чек-листа):

   ```
   lspci -nn | grep -Ei 'vga|3d|display'
   ```

   Внимание: `lspci` выводит адреса в hex. Если в адресе есть буквы `a`–`f` — переведи в десятичные. Формат в конфиге: `"PCI:bus:device:function"`, без домена `0000:` (например `0a:00.0` → `PCI:10:0:0`).

4. Склонируй конфиг прямо в будущую систему и подставь свою разметку:

   ```
   sudo mkdir -p /mnt/home/user
   sudo chown user:users /mnt/home/user        # если сменил логин — подставь свой
   git clone https://github.com/crackedglass/nixos-config /mnt/home/user/nixos-config
   cd /mnt/home/user/nixos-config

   sudo nixos-generate-config --dir /tmp/gen
   cp /tmp/gen/hardware-configuration.nix .    # заменит заглушку
   ```

5. Пройди чек-лист TODO из таблицы выше (`nano` в live-сессии).

6. Установка:

   ```
   sudo nixos-install --extra-experimental-features 'nix-command flakes' --flake .#ga605km
   sudo reboot
   ```

## После первого входа

Вход в GNOME под своим логином, дальше:

```
# репозиторий уже в ~/nixos-config — правки конфига и rebuild отсюда
cd ~/nixos-config

# авторизация в git-хостингах
gh auth login          # github (или добавь ssh-ключ)

# Flathub: разово импортировать магазин приложений
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

# Rust-тулчейн
rustup default stable

# Playwright MCP в Claude Code
claude mcp add playwright -- playwright-mcp
```

Обновления прошивок (UEFI/EC/SSD/touchpad) — через GNOME Software или `fwupdmgr`.

## dGPU и батарея

- Проверка, что dGPU спит (алиас `dgpu` из zsh):

  ```
  dgpu
  ```

  В выводе `runtime_status` все GPU должны быть `suspended`, плюс текущий режим cardwire. Не проверяй через `nvidia-smi` — он сам будит GPU.

- Работа от батареи: в меню systemd-boot выбери пункт со специализацией **battery-saver** — nvidia-модули вычеркнуты из ядра, устройства dGPU удалены через udev, потребление ~0 Вт. На сети — обычный пункт загрузки: cardwire сам вернёт hybrid-режим.

- Игры и тяжёлые приложения по умолчанию идут на iGPU. Запуск на dGPU:
  - параметры Steam: `nvidia-offload %command%`
  - или правый клик по приложению в лаунчере GNOME → «Launch using Discrete Graphics Card» (switcheroo от cardwire)

- CUDA-контейнеры Docker (`hardware.nvidia-container-toolkit`) сознательно выключены: любой контейнер с доступом к NVIDIA будит dGPU — на батарее их использовать нельзя. Включай опцию в `modules/docker.nix`, только если реально нужна.

- Для GPU-рендера Cycles в Blender включи OptiX в `home/packages.nix`:
  `(blender.override { cudaSupport = true; })` (тяжёлая пересборка + большой CUDA-closure).

## Обновление системы

```
cd ~/nixos-config
git pull
nix flake update                                   # свежие входы (nixpkgs и пр.)
sudo nixos-rebuild switch --flake .#ga605km
```

Откат, если что-то пошло не так: предыдущие поколения доступны в меню systemd-boot (systemd-boot → «NixOS ... (Generation N)»), либо `sudo nixos-rebuild switch --rollback`.
