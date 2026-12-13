{
  config,
  lib,
  osConfig,
  ...
}:

let
  inherit (osConfig) theme;

  ctrlNumberTabSwitching = "{84601290-bec9-494a-b11c-1baa897a9683}";
  darkReader = "addon@darkreader.org";
  onePassword = "{d634138d-c276-4fc8-924b-40a0ea21d284}";
  stylus = "{7a7a4a92-a2a0-41d1-9fd7-1e92480d612d}";
  ublockOrigin = "uBlock0@raymondhill.net";
  vimium = "{d7742d87-e61d-4b78-b8a1-b469842139fa}";

  forceInstalled = slug: {
    install_url = "https://addons.mozilla.org/firefox/downloads/latest/${slug}/latest.xpi";
    installation_mode = "force_installed";
  };

  themedChrome = ''
    :root,
    #navigator-toolbox {
      --toolbox-background-color: ${theme.palette.background.hex} !important;
      --toolbar-background-color: ${theme.palette.background.hex} !important;
      --lwt-accent-color: ${theme.palette.background.hex} !important;
      --tab-background-color-selected: ${theme.palette.surface.hex} !important;
      --toolbar-field-background-color: ${theme.palette.surface.hex} !important;
      --input-bgcolor: ${theme.palette.surface.hex} !important;
      --smartbar-background-color: ${theme.palette.surface.hex} !important;
      --panel-background-color: ${theme.palette.surface.hex} !important;
      --focus-outline-color: ${theme.palette.accent.hex} !important;
      --urlbar-box-background-color: ${theme.palette.surfaceLight.hex} !important;
      --urlbar-box-background-color-focus: ${theme.palette.surfaceLight.hex} !important;
      --tabpanel-background-color: ${theme.palette.background.hex} !important;
    }

    #navigator-toolbox,
    #TabsToolbar,
    #nav-bar {
      background-color: ${theme.palette.background.hex} !important;
    }

    .tab-background[selected] {
      background-color: ${theme.palette.surface.hex} !important;
    }

    .urlbar-background,
    #searchbar {
      background-color: ${theme.palette.surface.hex} !important;
    }

    #tabbrowser-tabpanels,
    .browserContainer {
      background: ${theme.palette.background.hex} !important;
    }

    #urlbar-searchmode-switcher {
      background-color: ${theme.palette.surfaceLight.hex} !important;
    }
  '';

  firstTabInsetMatchingTopGap = ''
    #TabsToolbar {
      padding-inline-start: calc(var(--tab-margin-block) - var(--tab-margin-overflow-clip)) !important;
    }
  '';

  emptyStartAndNewTabPage = {
    "browser.startup.homepage" = "about:blank";
    "browser.newtabpage.enabled" = false;
  };

  neverShowBookmarksBar."browser.toolbars.bookmarks.visibility" = "never";

  darkThemeSettings = {
    "extensions.activeThemeID" = "firefox-compact-dark@mozilla.org";
    "browser.theme.toolbar-theme" = 0;
    "browser.theme.content-theme" = 0;
    "layout.css.prefers-color-scheme.content-override" = 0;
    "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
  };

  profileDefaults = {
    settings = emptyStartAndNewTabPage // darkThemeSettings // neverShowBookmarksBar;
    userChrome = themedChrome + firstTabInsetMatchingTopGap;
  };

  profileLauncher = profile: {
    name = "Firefox ${lib.toSentenceCase profile}";
    icon = "firefox";
    exec = "firefox -P ${profile} %U";
    actions.private-window = {
      name = "New Private Window";
      exec = "firefox -P ${profile} --private-window %U";
    };
  };

  profileLaunchers = lib.mapAttrs' (
    profile: _: lib.nameValuePair "firefox-${profile}" (profileLauncher profile)
  ) config.programs.firefox.profiles;

  hiddenProfilelessLauncher.firefox = {
    name = "Firefox";
    exec = "firefox %U";
    noDisplay = true;
  };
in
{
  programs.firefox = {
    enable = true;

    policies.ExtensionSettings = {
      ${ctrlNumberTabSwitching} = forceInstalled "ctrl-number-to-switch-tabs";
      ${darkReader} = forceInstalled "darkreader";
      ${onePassword} = forceInstalled "1password-x-password-manager";
      ${stylus} = forceInstalled "styl-us";
      ${ublockOrigin} = forceInstalled "ublock-origin";
      ${vimium} = forceInstalled "vimium-ff";
    };

    profiles = {
      personal = profileDefaults // {
        id = 0;
        isDefault = true;
      };

      work = profileDefaults // {
        id = 1;
      };
    };
  };

  xdg.desktopEntries = hiddenProfilelessLauncher // profileLaunchers;
}
