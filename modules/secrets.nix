{ username, ... }:

{
  services.onepassword-secrets = {
    enable = true;

    secrets = {
      ollamaApiKey = {
        reference = "op://Workstation/Ollama/credential";
        owner = username;
      };

      knaveMailClientId = {
        reference = "op://Workstation/knave-mail Google OAuth/client_id";
        owner = username;
      };

      knaveMailClientSecret = {
        reference = "op://Workstation/knave-mail Google OAuth/client_secret";
        owner = username;
      };
    };
  };
}
