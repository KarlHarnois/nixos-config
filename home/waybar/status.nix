let
  terminal = "ghostty";
  launchTui = app: "${terminal} --class=local.${app} -e ${app}";
  refreshSeconds = 5;
  spaceItem = "21px";
in
{
  programs.waybar = {
    settings.mainBar = {
      "group/status".modules = [
        "cpu"
        "memory"
        "pulseaudio"
        "battery"
      ];

      cpu = {
        format = "cpu {usage}%";
        interval = refreshSeconds;
        tooltip = false;
        on-click = launchTui "btop";
      };

      memory = {
        format = "ram {percentage}%";
        min-length = 7;
        align = 1;
        interval = refreshSeconds;
        tooltip = false;
        on-click = launchTui "btop";
      };

      pulseaudio = {
        on-click = launchTui "wiremix";
        on-click-right = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
        scroll-step = 5;
        tooltip = false;
      };

      battery = {
        interval = refreshSeconds;
        tooltip = false;
        on-click = launchTui "power-menu";
      };
    };

    style = ''
      #cpu,
      #memory {
        padding: 0;
        margin-right: ${spaceItem};
      }

      #pulseaudio {
        margin-right: 0;
      }

      #battery {
        margin-left: ${spaceItem};
      }

      box#status {
        margin-right: 0;
      }
    '';
  };
}
