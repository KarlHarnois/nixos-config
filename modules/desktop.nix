{
  config,
  pkgs,
  username,
  ...
}:

{
  programs = {
    hyprland.enable = true;

    chromium = {
      enable = true;
      extraOpts = {
        BrowserColorScheme = "dark";
        BrowserThemeColor = config.theme.palette.background.hex;
      };
    };

    _1password.enable = true;

    _1password-gui = {
      enable = true;
      polkitPolicyOwners = [ username ];
    };
  };

  xdg.terminal-exec = {
    enable = true;
    settings.default = [ "com.mitchellh.ghostty.desktop" ];
  };

  security.rtkit.enable = true;

  security.pam.services.hyprlock = { };

  services = {
    gnome = {
      gnome-keyring.enable = true;
      gcr-ssh-agent.enable = false;
    };

    pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
    };

    greetd = {
      enable = true;
      settings = {
        initial_session = {
          command = "start-hyprland";
          user = username;
        };
        default_session.command = "${pkgs.tuigreet}/bin/tuigreet --cmd start-hyprland";
      };
    };
  };
}
