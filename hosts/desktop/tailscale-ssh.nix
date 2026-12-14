{ config, username, ... }:

let
  tailscaleSshPublicKeyPath = "${config.services.onepassword-secrets.outputDir}/tailscale-ssh.pub";
in
{
  services.onepassword-secrets.secrets.tailscaleSshPublicKey = {
    reference = "op://Workstation/tailscale-ssh/public key";
    path = tailscaleSshPublicKeyPath;
    owner = "root";
    mode = "0644";
  };

  services.openssh = {
    enable = true;
    openFirewall = false;
    authorizedKeysFiles = [ tailscaleSshPublicKeyPath ];
    authorizedKeysInHomedir = false;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
      AllowUsers = [ username ];
      AllowTcpForwarding = false;
      AllowAgentForwarding = false;
      AllowStreamLocalForwarding = false;
    };
  };

  networking.firewall.interfaces.${config.services.tailscale.interfaceName}.allowedTCPPorts =
    config.services.openssh.ports;
}
