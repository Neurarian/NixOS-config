{
  config,
  lib,
  pkgs,
  ...
}: {
  options = {
    hardware.services.backlight.enable = lib.mkEnableOption "Enable brightnessctl backlight control for notebook";
  };

  config = lib.mkIf config.hardware.services.backlight.enable {
    environment.systemPackages = [pkgs.brightnessctl];
  };
}
