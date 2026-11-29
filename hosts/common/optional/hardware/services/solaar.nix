{
  config,
  lib,
  ...
}: {
  options = {
    hardware.services.solaar.enable = lib.mkEnableOption "enable solaar for logitech periphery";
  };

  config = lib.mkIf config.hardware.services.solaar.enable {
    programs.solaar = {
      enable = true;
      userService.enable = true;
    };
  };
}
