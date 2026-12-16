{
  description = "Karl's NixOS configurations";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvim = {
      url = "github:nix-community/nixvim/nixos-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixos-hardware = {
      url = "github:NixOS/nixos-hardware";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    opnix = {
      url = "github:brizzbuzz/opnix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    opencode-session-label = {
      url = "github:KarlHarnois/opencode-session-label";
      flake = false;
    };

    ringleader = {
      url = "github:KarlHarnois/ringleader";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    design-system = {
      url = "github:KarlHarnois/design-system";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    knave-mail = {
      url = "github:KarlHarnois/knave-mail";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.design-system.follows = "design-system";
    };

    kogworks = {
      url = "github:KarlHarnois/kogworks";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    rmap = {
      url = "github:KarlHarnois/rmap";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    knave = {
      url = "github:knave-lang/knave/09023c9b76cb8f14583880de4b78da0bfbde3252";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    aurora.url = "github:aurora-silicon/nixos-aurora/channel-testing";

    home-manager-aurora = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "aurora/nixpkgs";
    };

    nixvim-aurora = {
      url = "github:nix-community/nixvim/nixos-26.11";
      inputs.nixpkgs.follows = "aurora/nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      nixvim,
      nixos-hardware,
      disko,
      opnix,
      opencode-session-label,
      ringleader,
      design-system,
      knave-mail,
      kogworks,
      rmap,
      knave,
      aurora,
      home-manager-aurora,
      nixvim-aurora,
      ...
    }:
    let
      inherit (pcPlatform) system;
      pkgs = nixpkgs.legacyPackages.${system};

      username = "karl";

      pcPlatform = {
        system = "x86_64-linux";
        inherit (nixpkgs.lib) nixosSystem;
        inherit home-manager nixvim;
      };

      appleSiliconPlatform = {
        system = "aarch64-linux";
        inherit (aurora.inputs.nixpkgs.lib) nixosSystem;
        home-manager = home-manager-aurora;
        nixvim = nixvim-aurora;
      };

      unstablePackagesFor =
        platform:
        import nixpkgs-unstable {
          inherit (platform) system;
          config.allowUnfreePredicate = pkg: builtins.elem (nixpkgs.lib.getName pkg) [ "claude-code" ];
        };

      sharedFor = platform: {
        imports = [
          ./modules
          platform.home-manager.nixosModules.home-manager
          opnix.nixosModules.default
        ];

        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;
          extraSpecialArgs = {
            inherit opencode-session-label;
            unstablePackages = unstablePackagesFor platform;
            ringleader = ringleader.packages.${platform.system}.default;
            knave-mail = knave-mail.packages.${platform.system}.default;
            kogworks = kogworks.packages.${platform.system}.default;
            rmap = rmap.packages.${platform.system}.default;
            knave = knave.packages.${platform.system}.default;
          };
          sharedModules = [
            platform.nixvim.homeModules.nixvim
            design-system.homeManagerModules.default
            ({ pkgs, ... }: { programs.nixvim.nixpkgs.pkgs = pkgs; })
          ];
          users.${username} = ./home;
        };
      };

      mkSystemFor =
        platform: modules:
        platform.nixosSystem {
          inherit (platform) system;
          specialArgs = {
            inherit username;
            unstablePackages = unstablePackagesFor platform;
            stablePackages = nixpkgs.legacyPackages.${platform.system};
            designSystemGenerated = design-system.lib.generated;
          };
          modules = [ (sharedFor platform) ] ++ modules;
        };

      mkSystem = mkSystemFor pcPlatform;

      mkBareMetal =
        modules:
        mkSystem (
          [
            ./hosts/bare-metal.nix
            disko.nixosModules.disko
          ]
          ++ modules
        );

      mkAppleSilicon =
        modules:
        mkSystemFor appleSiliconPlatform (
          [
            aurora.inputs.apple-silicon.nixosModules.default
            aurora.nixosModules.default
            aurora.nixosModules.installed
            {
              nixpkgs.overlays = [
                aurora.inputs.apple-silicon.overlays.default
                aurora.overlays.default
              ];
            }
          ]
          ++ modules
        );

      vmSystem = mkSystem [ ./hosts/vm ];

      vmRunner = vmSystem.config.system.build.vm;

      frameworkSystem = mkBareMetal [
        ./hosts/framework
        nixos-hardware.nixosModules.framework-intel-core-ultra-series1
      ];

      m700System = mkBareMetal [
        ./hosts/m700
        "${nixos-hardware}/common/cpu/intel/skylake"
      ];

      desktopSystem = mkBareMetal [
        ./hosts/desktop
        "${nixos-hardware}/common/cpu/amd/pstate.nix"
        "${nixos-hardware}/common/gpu/amd"
        "${nixos-hardware}/common/pc/ssd"
      ];

      macbookSystem = mkAppleSilicon [ ./hosts/macbook ];
    in
    {
      nixosConfigurations = {
        framework = frameworkSystem;
        m700 = m700System;
        desktop = desktopSystem;
        macbook = macbookSystem;
      };

      packages.${system} = {
        vm = vmRunner;
        vmToplevel = vmSystem.config.virtualisation.vmVariant.system.build.toplevel;
        l2tp-commands = pkgs.callPackage ./modules/l2tp-client/commands.nix { };
      };

      formatter.${system} = pkgs.nixfmt-tree;

      checks.${system} = {
        vm = vmRunner;

        framework = frameworkSystem.config.system.build.toplevel;

        m700 = m700System.config.system.build.toplevel;

        desktop = desktopSystem.config.system.build.toplevel;

        formatting = pkgs.runCommand "check-formatting" { } ''
          cp --recursive ${self} source
          chmod --recursive u+w source
          cd source
          ${nixpkgs.lib.getExe self.formatter.${system}} --ci
          touch $out
        '';

        lint = pkgs.runCommand "check-lint" { nativeBuildInputs = [ pkgs.statix ]; } ''
          statix check ${self}
          touch $out
        '';

        dead-code = pkgs.runCommand "check-dead-code" { nativeBuildInputs = [ pkgs.deadnix ]; } ''
          deadnix --fail ${self}
          touch $out
        '';
      };
    };
}
