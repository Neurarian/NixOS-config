{self, ...}: {
  flake.overlays.default = let
    pack = "${self}/packages";
    pyPack = "${pack}/python";
    nvimPack = self.nixosConfigurations.Loki.config.home-manager.users.${self.lib.user}.nixCats.out.packages;
  in
    final: prev: let
      cellposePython = final.python312;
    in {
      # Nvim packages
      nixCats = nvimPack.nvimFull;
      nixCatsStripped = nvimPack.nvimStripped;

      # Patched binaries
      saint = prev.callPackage "${pack}/saint.nix" {};

      # Python packages
      pythonPackagesExtensions =
        prev.pythonPackagesExtensions
        ++ [
          (pyFinal: pyPrev: {
            roifile = pyFinal.callPackage "${pyPack}/roifile.nix" {};
            fill-voids = pyFinal.callPackage "${pyPack}/fill-voids.nix" {};
            segment-anything = pyFinal.callPackage "${pyPack}/segment-anything.nix" {};
            cellpose = pyFinal.callPackage "${pyPack}/cellpose.nix" {
              # Mitigate test failure
              pyqtgraph = pyPrev.pyqtgraph.overridePythonAttrs (old: {
                disabledTestPaths = (old.disabledTestPaths or []) ++ ["tests/exporters/test_svg.py"];
              });
            };
          })
        ];

      # Top-level app
      cellpose = cellposePython.pkgs.toPythonApplication cellposePython.pkgs.cellpose;
    };
}
