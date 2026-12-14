{
  config,
  lib,
  pkgs,
  ...
}:

let
  qutebrowser = lib.getExe config.programs.qutebrowser.package;

  qutebrowserDiscardingLogs = pkgs.writeShellScript "qutebrowser-discarding-logs" ''
    exec ${qutebrowser} "$@" >/dev/null 2>&1
  '';
in
{
  xdg.desktopEntries."org.qutebrowser.qutebrowser" = {
    name = "qutebrowser";
    genericName = "Web Browser";
    icon = "qutebrowser";
    exec = "${qutebrowserDiscardingLogs} --untrusted-args %u";
    categories = [
      "Network"
      "WebBrowser"
    ];
    mimeType = [
      "text/html"
      "application/xhtml+xml"
      "x-scheme-handler/http"
      "x-scheme-handler/https"
      "x-scheme-handler/qute"
    ];
    settings.StartupWMClass = "qutebrowser";
  };
}
