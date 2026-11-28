{lib, ...}: {
  imports = [
    ./makima.nix
    ./mpd.nix
    ./polkit.nix
    ./power-monitor.nix
  ];
  makima.enable = lib.mkDefault false;
  mpd.enable = lib.mkDefault false;
  power_monitor.enable = lib.mkDefault false;
  polkit_gnome.enable = lib.mkDefault false;
}
