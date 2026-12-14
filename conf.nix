{
  pkgs,
  config,
  ...
}:

{
  imports = [
    ./modules/grub.nix
    ./modules/desktop.nix
    ./modules/git.nix
    ./modules/gnupg.nix
    ./modules/home-manager.nix
    ./modules/services/openssh.nix
    ./modules/pkgs/system.nix
    ./modules/pkgs/fonts.nix
    ./modules/home/user.nix
    # ./modules/services/apache.nix
    # ./modules/services/create_ap.nix
    ./modules/services/jellyfin.nix
    # ./modules/services/mysql.nix
    ./modules/services/mongodb.nix
    # ./modules/services/postgres.nix
  ];
  # latest kernel
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # bluetooth
  # hardware.bluetooth.enable = true;

  # network
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  # time & locale
  time.timeZone = "America/Sao_Paulo";
  i18n.defaultLocale = "en_US.UTF-8";
  console = {
    keyMap = "br-abnt2";
    font = "Lat2-Terminus16";
  };
  security.pam.services.swaylock-plugin = {
    text = config.security.pam.services.swaylock.text;
  };
  security.polkit.enable = true;
  programs.nix-ld.enable = true;

  # pipewire
  services.pipewire = {
    enable = true;
    pulse.enable = true;
    alsa.enable = true;
  };
  # touchpad
  services.libinput.enable = true;
  # Enable the CUPS printing service
  services.printing.enable = true;

  # Install driver packages for Brother printers.
  # 'brlaser' supports many Brother laser printers.
  # 'brgenml1cupswrapper' provides generic drivers for a wider range of models.
  services.printing.drivers = with pkgs; [
    brlaser
    brgenml1cupswrapper
    brgenml1lpr
  ];

  # Enable the graphical CUPS administration tool
  programs.system-config-printer.enable = true;

  # Enable Avahi for automatic network printer discovery (mDNS)
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nixpkgs.config.allowUnfree = true;
  system.stateVersion = "26.05";
}
