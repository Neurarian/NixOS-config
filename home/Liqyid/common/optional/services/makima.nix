{
  config,
  lib,
  pkgs,
  ...
}: {
  options.makima = {
    enable = lib.mkEnableOption "makima input remapper";
    devices = lib.mkOption {
      type = lib.types.attrsOf lib.types.str;
      default = {};
      description = "Attribute set of device name → TOML config content";
    };
  };

  config = lib.mkIf config.makima.enable {
    home.packages = [pkgs.makima];

    xdg.configFile =
      lib.mapAttrs' (
        name: content:
          lib.nameValuePair "makima/${name}.toml" {text = content;}
      )
      config.makima.devices;

    systemd.user.services.makima = {
      Unit = {
        Description = "Makima input remapper";
        After = ["graphical-session.target"];
      };
      Service = {
        ExecStart = "${pkgs.makima}/bin/makima";
        Restart = "on-failure";
      };
      Install.WantedBy = ["graphical-session.target"];
    };
  };
}
