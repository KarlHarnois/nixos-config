{
  osConfig,
  pkgs,
  knave-mail,
  ...
}:

let
  secretPaths = osConfig.services.onepassword-secrets.secretPaths;

  knaveMailWithSecrets = pkgs.writeShellApplication {
    name = "knave-mail";
    text = ''
      KNAVE_MAIL_CLIENT_ID=$(< ${secretPaths.knaveMailClientId})
      KNAVE_MAIL_CLIENT_SECRET=$(< ${secretPaths.knaveMailClientSecret})
      export KNAVE_MAIL_CLIENT_ID KNAVE_MAIL_CLIENT_SECRET
      exec ${knave-mail}/bin/knave-mail "$@"
    '';
  };
in
{
  home.packages = [ knaveMailWithSecrets ];

  xdg.configFile."knave-mail/keymap.knv" = {
    force = true;
    text = ''
      (keymap (insert "jj" "<Esc>") (normal "<CR>" "o<Esc>"))
    '';
  };
}
