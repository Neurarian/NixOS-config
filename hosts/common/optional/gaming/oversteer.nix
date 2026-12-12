{
  pkgs,
  lib,
  config,
  ...
}: {
  options.gaming.oversteer.enable =
    lib.mkEnableOption "enable oversteer FFB control";

  config = lib.mkIf config.gaming.oversteer.enable {
    services.udev.packages = with pkgs; [oversteer];
  };
}
