{lib, ...}: {
  imports = [
    ./makima.nix
    ./mpd.nix
    ./power-monitor.nix
  ];
  makima.enable = lib.mkDefault false;
  mpd.enable = lib.mkDefault false;
  power_monitor.enable = lib.mkDefault false;
}
