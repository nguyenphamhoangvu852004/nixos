{
  config,
  pkgs,
  pkgs-unstable,
  ...
}:
{
  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.sessionVariables = {
    GTK_IM_MODULE = "fcitx";
    QT_IM_MODULE = "fcitx";
    XMODIFIERS = "@im=fcitx";
    SDL_IM_MODULE = "fcitx";
    GLFW_IM_MODULE = "ibus";
  };
  environment.shellAliases = {
    checkpower = "upower -i /org/freedesktop/UPower/devices/line_power_ACAD | grep online";
  };

  environment.systemPackages = with pkgs; [
    dig # tool check dns
    brave # browser
    bat # tool works same as cat but go with color enhanced
    file
    man-pages
    man-pages-posix
    xwayland-satellite
    stow # dotfiles manager
    lazygit # minimal git UI
    tealdeer # composit all guideline for tools
    tmux # shell controller
    eza # same as command "ls"
    lazydocker # minimal docker UI
    oh-my-posh # custome for zsh
    alacritty # terminal
    kdePackages.kamoso # webcam
    pkgs-unstable.chatgpt
    adwaita-icon-theme
    corefonts
    vista-fonts
    # home-manager
    discord
    telegram-desktop
    vegeta # APi Performance tools
    wpsoffice-cn
    mindustry
    postman
    git
    github-cli
    vlc
    neovim
    google-chrome
    vscode
    jetbrains.idea
    jetbrains.datagrip
    drawio
    codex
    openjdk21
    nodejs_24
    pnpm
    python314
    uv
    maven
    obsidian
    gcc
    gnutar
    cargo
    gnumake
    pkg-config
    go
    curl
    wget
    unzip
    jq
    ripgrep
    gradle
    lua52Packages.tree-sitter-cli
    lua55Packages.fzf-lua
    fastfetch
    htop
    fzf
    (pkgs.symlinkJoin {
      name = "obs-studio-with-nvidia";

      paths = [ pkgs.obs-studio ];
      nativeBuildInputs = [ pkgs.makeWrapper ];

      postBuild = ''
        wrapProgram "$out/bin/obs" \
          --prefix LD_LIBRARY_PATH : /run/opengl-driver/lib
      '';
    })
    (pkgs.discord.override {
      commandLineArgs = "--ozone-platform=x11";
    })
  ];

  documentation = {
    enable = true;
    man.enable = true;
    dev.enable = true;
  };
}
