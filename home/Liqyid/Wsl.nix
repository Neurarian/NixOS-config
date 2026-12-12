{pkgs, ...}: {
  imports = [
    ./common
  ];

  # Host specific packages to install in user env
  home.packages = [
    pkgs.saint
    pkgs.cudatoolkit
  ];
  desktop = {
    applications = {
      zotero.enable = true;
      firefox.enable = true;
    };
  };
}
