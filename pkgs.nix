{ pkgs, ... }:

{
  #Flatpak
  services.flatpak.packages = [ 
  "org.jdownloader.JDownloader"
  "gg.norisk.NoRiskClientLauncherV3"
  "com.github.tchx84.Flatseal"
  ];

  # Hyprland
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
    withUWSM = true;
  };

programs.noctalia = {
  enable = true;
};
  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
     xdg-desktop-portal-hyprland
     xdg-desktop-portal-gtk
    ];
   config.common.default = "hyprland";
  };
  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ 80 ];
    allowedUDPPortRanges = [];
  };
  # SDDM
  services.flatpak.enable = true;
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    wayland.compositor = "kwin";
    theme = "catppuccin-mocha-mauve";
    settings.Theme = {
      CursorTheme = "Bibata-Modern-Ice";
      CursorSize = 24;
    };
  };
  systemd.services.display-manager.environment = {
    XCURSOR_THEME = "Bibata-Modern-Ice";
    XCURSOR_SIZE = "24";
    XCURSOR_PATH = "/run/current-system/sw/share/icons:${pkgs.bibata-cursors}/share/icons";
  };

  # Services
  services.openssh.enable = true;
  services.mullvad-vpn.enable = true;
  services.udisks2.enable = true;
  programs.nix-ld.enable = true;
  programs.neovim = {
    enable = true;
    defaultEditor = true;
  };

  # PKGS
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  environment.systemPackages = with pkgs; [
  (pkgs.catppuccin-sddm.override {
      flavor = "mocha";
      accent = "mauve";
    })
    vim
    wget
    fastfetch
    unrar-wrapper
    wine
    steam
    nautilus
    yarn
    rustc
    cargo
    rclone
    opencode
    zig
    tree-sitter
    pkg-config
    discord
    obs-studio
    python3
    mcpelauncher-ui-qt
    zoxide
    jdk
    foot
    btop
    hyprpaper
    kdePackages.gwenview
    pfetch
    gnome-disk-utility
    scrcpy
    qbittorrent
    wlroots
    jellyfin-desktop
    tree
    git
    wev
    fd
    lazygit
    unzip
    ghostscript
    imagemagick
    lf
    durdraw
    caligula
    pastel
    astroterm
    bat
    go
    nmgui
    yt-dlp
    mpv
    tealdeer
    fzf
    xclip
    neovim
    ripgrep
    nixpkgs-fmt
    nodejs
    gcc
    pamixer
    fetch
    cava
    cmatrix
    zsh
    kdePackages.kdenlive
    oh-my-zsh
    zsh-powerlevel10k
    libreoffice
    virt-manager
    librewolf
    quickshell
    libnotify
    hyprshutdown
    hyprlock
    hyprpicker
    hyprcursor
    bibata-cursors
    wiremix
    wlogout
    vscodium
  ];

  system.stateVersion = "26.05";
}
