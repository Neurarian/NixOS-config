{user, ...}: {
  imports = [
    ./core
    ./optional
  ];
  home = {
    username = "${user}";
    homeDirectory = "/home/${user}";
    stateVersion = "26.05";
  };

  xdg = {
    enable = true;
    userDirs = {
      enable = true;
      createDirectories = true;
    };
  };
}
