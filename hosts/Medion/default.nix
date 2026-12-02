{
  inputs,
  pkgs,
  config,
  ...
}: {
  imports = [
    ./disk-config.nix
    ./hardware-configuration.nix
    ../common/core
    ../common/optional
    inputs.disko.nixosModules.disko
  ];
  environment.systemPackages = [pkgs.brightnessctl];

  networking = {
    hostName = "Medion"; # Define your hostname.
    networkmanager.ensureProfiles.profiles.ChArian_Inet.connection.interface-name = "wlp110s0";
    interfaces.enp109s0f1.wakeOnLan = {
      enable = true;
      policy = ["magic"];
    };
    # FOSS Airdrop alternative
    localsend.enable = true;
    # Wifi & local SSH
    services = {
      ssh.enable = true;
      wifi.enable = true;
    };
  };

  services = {
    # Enable TRIM
    fstrim.enable = true;
    logind.settings.Login = {
      HandleLidSwitch = "ignore";
      HandleLidSwitchExternalPower = "ignore";
      HandleLidSwitchDocked = "ignore";
    };
    printing.enable = true;
    libinput.enable = true;
    # Load nvidia driver for Xorg and Wayland
    xserver.videoDrivers = ["nvidia"];
  };
  hardware = {
    services = {
      powermanagement = {
        enable = true;
        # Intel xHCI USB controller
        keepAwake = ["0000:00:14.0"];
      };
      # Enable fn keybindings
      actkbd.enable = true;
      coolercontrol.enable = true;
      solaar.enable = true;
    };
    graphics = {
      enable = true;
    };
    bluetooth.enable = true;
    nvidia = {
      # Modesetting is required.
      modesetting.enable = true;
      powerManagement.enable = false;
      powerManagement.finegrained = false;
      open = false;
      nvidiaSettings = true;
      package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
      prime = {
        # Hybrid Graphics configuration.
        sync.enable = true;
        intelBusId = "PCI:0:0:2";
        nvidiaBusId = "PCI:0:1:0";
      };
    };
  };

  gaming.steam.enable = true;
  security.pam.services.hyprlock = {};

  /*
     # Option to attach GPU to VFIO on boot
  specialisation."VFIO".configuration = {
    libvirt.vfioNvidiaIntel.vfioOnBoot.enable = true;
    system.nixos.tags = ["with-vfio"];
    gpuPowerManagement.disable = true;
  };
  */

  # VMs
  virtualisation.libvirt = {
    enable = true;
    qemuHook = {
      enable = true;
      vmName = "win11";
      gpuModule = "nvidia";
      vfioModule = "vfio-pci";
    };
    vfioNvidiaIntel = {
      enable = true;
      nvidiaDeviceIds = [
        # GTX 1070M
        "10de:1be1" # Graphics
        "10de:10f0" # Audio
      ];
    };
  };
  desktop = {
    enable = true;
    hyprlandLaunchCommand = "hyprwrapperNvidia";
  };

  nixpkgs.config = {
    nvidia.acceptLicense = true;
    allowUnfree = true;
  };
  system.stateVersion = "26.05";
}
