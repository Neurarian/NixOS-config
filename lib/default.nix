{
  inputs,
  self,
  ...
}: {
  flake.lib = rec {
    user = "Liqyid";
    overlays = [
      inputs.neovim-nightly-overlay.overlays.default
      self.overlays.default
    ];

    mkPkgs = system:
      import inputs.nixpkgs {
        inherit system overlays;
        config.allowUnfree = true;
      };

    mkSystem = hostname: {
      system ? "x86_64-linux",
      extraModules ? [],
    }:
      inputs.nixpkgs.lib.nixosSystem {
        specialArgs = {
          inherit inputs user;
        };
        modules =
          [
            "${self}/hosts/${hostname}"
            inputs.home-manager.nixosModules.home-manager
            {
              nixpkgs = {
                hostPlatform = system;
                inherit overlays;
                config.allowUnfree = true;
              };
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                extraSpecialArgs = {
                  inherit inputs system user;
                };
                users.${user} = {
                  imports = [
                    "${self}/home/${user}/${hostname}.nix"
                    inputs.catppuccin.homeModules.catppuccin
                  ];
                };
              };
            }
          ]
          ++ extraModules;
      };
  };
}
