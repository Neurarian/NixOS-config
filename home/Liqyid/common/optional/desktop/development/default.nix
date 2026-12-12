{lib, ...}: {
  imports = [
    ./arduino.nix
    ./claude.nix
  ];
  desktop.development = {
    arduino.enable = lib.mkDefault false;
  };
}
