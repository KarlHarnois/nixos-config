{
  config,
  stablePackages,
  username,
  ...
}:

let
  configDir = "${config.users.users.${username}.home}/.snowflake";

  attachedFile = name: {
    reference = "op://Workstation/snowflake-cli/${name}";
    kind = "file";
    path = "${configDir}/${name}";
    owner = username;
  };
in
{
  environment.systemPackages = [ stablePackages.snowflake-cli ];

  systemd.tmpfiles.rules = [ "d ${configDir} 0700 ${username} users -" ];

  services.onepassword-secrets.secrets = {
    snowflakeConnections = attachedFile "connections.toml";
    snowflakePrivateKey = attachedFile "rsa_key.p8";
  };
}
