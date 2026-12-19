{
  description = "reproducible nixos system";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    # add home manager for user customizations like zsh/omz
    home-manager = {
    url = "github:nix-community/home-manager/release-26.11";
    inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ...}: {
    nixosConfigurations.desktop = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        home-manager.nixosModules.home-manager

        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;

          home-manager.users.natek = import ./home.nix;
        }

        { lib, pkgs, ... }: {
          systemd.user.services.kitty-zsh-login = {
            enabled = true;
            description = "Launch Kitty with ZSH rice";
            type = "oneshot";
            path = [ pkgs.coreutils.bin/bash ];
            serviceConfig = { TimeoutStartSec = 10; ExecStart = ''bash --noprofile --norc -c 'source ${config.programs.zsh.shellInitScript} 2>/dev/null && exec kitty --enable-socket' ; };
          };
        }

        ./configuration.nix
      ];
    };
  };
}
