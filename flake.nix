{
  description = "NixOS для ASUS GA605KM (Ryzen AI 7 350 + RTX 5060 Laptop): GNOME, home-manager, отключение dGPU на батарее";

  inputs = {
    # unstable: новому железу (Krackan Point + Blackwell) нужны свежие ядро и драйверы
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    nixos-hardware.url = "github:NixOS/nixos-hardware";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { self, nixpkgs, nixos-hardware, home-manager }:
    {
      nixosConfigurations.ga450km = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./configuration.nix
          ./hardware-configuration.nix

          # nixos-hardware: собираем конфиг из common-модулей (готового модуля
          # под GA450KM нет — модель слишком новая)
          nixos-hardware.nixosModules.common-cpu-amd          # микрокод AMD
          nixos-hardware.nixosModules.common-cpu-amd-pstate    # amd_pstate + schedutil
          nixos-hardware.nixosModules.common-gpu-amd           # iGPU Radeon 840M
          nixos-hardware.nixosModules.common-gpu-nvidia        # PRIME offload + primeBatterySaverSpecialisation
          # Blackwell (RTX 50xx): форсирует hardware.nvidia.open = true.
          # Флейк-атрибута у него нет, подключаем по пути в репо.
          (nixos-hardware + "/common/gpu/nvidia/blackwell")
          nixos-hardware.nixosModules.common-pc-laptop
          nixos-hardware.nixosModules.common-pc-laptop-ssd     # fstrim и т.п.
          nixos-hardware.nixosModules.asus-battery             # лимит заряда АКБ

          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "hm-backup";
            home-manager.users.user = import ./home.nix;      # TODO: замени "user" на свой логин (и в configuration.nix)
          }
        ];
      };
    };
}
