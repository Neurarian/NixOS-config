{
  user,
  lib,
  ...
}: {
  home = {
    username = "${user}";
    homeDirectory = "/home/${user}";
    stateVersion = "26.05";
  };

  imports = [
    ./common
  ];
  xdg = {
    enable = true;
    userDirs = {
      enable = true;
      createDirectories = true;
    };
  };

  desktop = {
    # Enable entire hypr-ecosystem
    hypr.enable = true;
    # GUI
    applications = {
      ags.enable = true;
      nautilus.enable = true;
      firefox.enable = true;
      zen-browser.enable = true;
      resources.enable = true;
      gnome-control-center.enable = true;
      # Music
      ytmusic.enable = true;
      # VFIO
      looking-glass.enable = true;
    };
    theming = {
      gtk.enable = true;
    };
  };

  # Remap mouse side buttons to shift/ctrl
  makima = {
    enable = true;
    devices."Logitech G705 Mouse" = ''
      [settings]
      CUSTOM_MODIFIERS = "BTN_SIDE-BTN_EXTRA"

      [remap]
      BTN_EXTRA = ["KEY_LEFTSHIFT"]
      BTN_SIDE = ["KEY_LEFTCTRL"]
    '';
  };

  # Music daemon
  mpd.enable = true;

  scripts = {
    hyprlandWrapper = {
      gpuType = "nvidia";
    };
  };

  # Services
  systemd.user.enable = true;
  power_monitor.enable = true;
  polkit_gnome.enable = true;

  wayland.windowManager.hyprland.settings = {
    config = {
      render.direct_scanout = lib.mkForce false;
      input.kb_layout = lib.mkForce "de, us";
    };
    monitor = [
      {
        output = "HDMI-A-1";
        mode = "2560x1440@144";
        position = "0x0";
        bitdepth = 10;
        cm = "hdr";
        sdrbrightness = 1.0;
        sdrsaturation = 1.0;
        scale = 1;
      }
    ];
  };
}
