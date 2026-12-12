{
  inputs,
  lib,
  config,
  ...
}: {
  imports = [
    inputs.matshell.homeManagerModules.default
  ];

  options = {
    desktop.applications.ags.enable = lib.mkEnableOption "enable aylurs gtk shell";
  };

  config = lib.mkIf config.desktop.applications.ags.enable {
    systemd.user.services.matshell.Service.Environment = [
      "GDK_WAYLAND_DISABLE=ext_background_effect_manager_v1"
    ];
    programs.matshell = {
      enable = true;
      autostart = true;
      matugenConfig = true;
    };
  };
}
