{
  config,
  pkgs,
  lib,
  user,
  ...
}: {
  options = {
    gaming.vr.enable = lib.mkEnableOption "enable OpenVR";
  };

  config = lib.mkIf config.gaming.vr.enable {
    services = {
      wivrn = {
        enable = true;
        monadoEnvironment = {
          XRT_COMPOSITOR_COMPUTE = "1";
          XRT_DEBUG_GUI = "0";
        };
        openFirewall = true;
        autoStart = true;
        config = {
          enable = true;
          json = {
            # 1.0x foveation scaling
            scale = 1.0;
            # 100 Mb/s
            bitrate = 100000000;
            encoders = [
              {
                encoder = "vaapi";
                codec = "h265";
                # 1.0 x 1.0 scaling
                width = 1.0;
                height = 1.0;
                offset_x = 0.0;
                offset_y = 0.0;
              }
            ];
          };
        };
      };
    };
    # Required for developer mode & wired PCVR
    environment.systemPackages = [
      pkgs.android-tools
    ];
    users.users.${user}.extraGroups = ["adbusers"];
  };
}
