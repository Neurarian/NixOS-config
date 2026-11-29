{
  lib,
  config,
  ...
}: let
  cfg = config.hardware.services.powermanagement;
in {
  options.hardware.services.powermanagement = {
    enable = lib.mkEnableOption "Enable notebook powermanagement module";

    keepAwake = lib.mkOption {
      type = lib.types.listOf lib.types.str;
      default = [];
      example = ["0000:00:14.0"];
      description = "PCI devices to exclude from powertop's runtime power management.";
    };
  };

  config = lib.mkIf cfg.enable {
    powerManagement = {
      enable = true;
      powertop.enable = true;
    };

    # Undo powertop's auto-tune for selected devices
    systemd.services.powertop.postStart = lib.mkIf (cfg.keepAwake != []) (
      lib.concatMapStringsSep "\n"
      (dev: "echo on > /sys/bus/pci/devices/${dev}/power/control")
      cfg.keepAwake
    );

    services = {
      power-profiles-daemon.enable = true;
      upower.enable = true;
    };
    hardware.services.backlight.enable = true;
  };
}
