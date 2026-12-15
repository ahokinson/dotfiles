/**
  Build NixOS and nix-darwin systems keyed by hostname. Workstations use
  the shared overlay and Home Manager; Raspberry Pi appliances use the
  board flake's system builder and package set.

  `formatter`, `checks` and `devShells` are keyed by build platform.
  `overlays.default` exposes the workstation package overrides separately.

  # Inputs

  First-party release tags change explicitly; `lifesaver` and `mitos` follow
  their development branches. The Pi flake keeps its tested nixpkgs revision
  for its kernel, firmware and boot loader. `nvim` and `simple-icons` supply
  source trees rather than flake outputs.
*/
{
  description = "Unified Nix flake for NixOS (incl. Asahi/Apple Silicon) and macOS.";

  inputs = {
    catppuccin.url = "github:catppuccin/nix";
    catppuccin.inputs.nixpkgs.follows = "nixpkgs";

    cosmic-manager = {
      url = "github:HeitorAugustoLN/cosmic-manager";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    bloom = {
      url = "github:ahokinson/bloom/v0.2.1";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    busy-nas = {
      url = "github:ahokinson/busy-nas/v0.1.3";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    cerberus = {
      url = "github:ahokinson/cerberus/v0.1.3";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    clipleaks = {
      url = "github:ahokinson/clipleaks/v0.1.2";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    git-hooks = {
      url = "github:cachix/git-hooks.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hex = {
      url = "github:anomalyco/hex/v3.4.0";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    lifesaver = {
      url = "github:ahokinson/lifesaver/develop";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    mac-app-util = {
      url = "github:hraban/mac-app-util";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    mitos = {
      url = "github:ahokinson/mitos/develop";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-hardware = {
      url = "github:NixOS/nixos-hardware";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-apple-silicon = {
      url = "github:nix-community/nixos-apple-silicon";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-raspberrypi.url = "github:nvmd/nixos-raspberrypi";

    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    pharos = {
      url = "github:ahokinson/pharos/v0.2.5";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    psyche = {
      url = "github:ahokinson/psyche/v0.1.1";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    reliquary = {
      url = "github:ahokinson/reliquary/v0.1.4";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nvim.url = "github:ahokinson/nvim";
    nvim.flake = false;

    simple-icons.url = "github:simple-icons/simple-icons";
    simple-icons.flake = false;

    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser.url = "github:0xc000022070/zen-browser-flake";
    zen-browser.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      nix-darwin,
      ...
    }:
    let
      selfPath = subpath: self + "/${subpath}";

      username = "anders";

      overlays.default = import (selfPath "overlays/default.nix") inputs;

      mkNixos =
        hostPlatform: hostPath:
        nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs selfPath username; };
          modules = [
            { nixpkgs.hostPlatform = hostPlatform; }
            { nixpkgs.overlays = [ overlays.default ]; }
            (selfPath "hosts/${hostPath}")
          ];
        };

      mkDarwin =
        hostPath:
        nix-darwin.lib.darwinSystem {
          specialArgs = { inherit inputs selfPath username; };
          modules = [
            { nixpkgs.hostPlatform = "aarch64-darwin"; }
            { nixpkgs.overlays = [ overlays.default ]; }
            (selfPath "hosts/${hostPath}")
          ];
        };

      mkRaspberryPi =
        hostPath:
        inputs.nixos-raspberrypi.lib.nixosSystem {
          specialArgs = { inherit inputs selfPath username; };
          modules = [ (selfPath "hosts/${hostPath}") ];
        };

      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];
      eachSystem = f: nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});

      treefmtEval = eachSystem (pkgs: inputs.treefmt-nix.lib.evalModule pkgs (selfPath "treefmt.nix"));

      gitHooks = eachSystem (
        pkgs:
        inputs.git-hooks.lib.${pkgs.system}.run {
          src = self;
          hooks = {
            treefmt.enable = true;
            treefmt.packageOverrides.treefmt = treefmtEval.${pkgs.system}.config.build.wrapper;
            ripsecrets.enable = true;
          };
        }
      );
    in
    {
      nixosConfigurations.framework13-amd-ryzen = mkNixos "x86_64-linux" "nixos/x86_64/framework13-amd-ryzen";

      darwinConfigurations.macbookpro14-m1-pro = mkDarwin "darwin/macbookpro14-m1-pro";

      darwinConfigurations.macstudio-m1-max = mkDarwin "darwin/macstudio-m1-max";

      darwinConfigurations.macbookpro16-m5 = mkDarwin "darwin/macbookpro16-m5";

      nixosConfigurations.bookpro14-m1-pro = mkNixos "aarch64-linux" "nixos/asahi/bookpro14-m1-pro";

      nixosConfigurations.studio-m1-max = mkNixos "aarch64-linux" "nixos/asahi/studio-m1-max";

      nixosConfigurations.pi-hole = mkRaspberryPi "nixos/raspberry-pi/pi-hole";

      nixosConfigurations.pi-nas = mkRaspberryPi "nixos/raspberry-pi/pi-nas";

      formatter = eachSystem (pkgs: treefmtEval.${pkgs.system}.config.build.wrapper);

      checks = eachSystem (pkgs: {
        formatting = treefmtEval.${pkgs.system}.config.build.check self;
        pre-commit = gitHooks.${pkgs.system};
      });

      devShells = eachSystem (pkgs: {
        default = pkgs.mkShellNoCC {
          inherit (gitHooks.${pkgs.system}) shellHook;
          packages = gitHooks.${pkgs.system}.enabledPackages;
        };
      });

      inherit overlays;
    };
}
