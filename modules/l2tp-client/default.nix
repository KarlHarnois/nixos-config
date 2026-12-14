{ pkgs, ... }:

let
  stateDir = "/var/lib/l2tp";

  commands = pkgs.callPackage ./commands.nix { };

  strongswanWithIkev1 = pkgs.strongswan.overrideAttrs (previous: {
    configureFlags = previous.configureFlags ++ [ "--enable-ikev1" ];
  });

  daemonConf = pkgs.writeText "strongswan.conf" ''
    charon {
      plugins {
        # xl2tpd is IPv4 only, so an IPv6 IKE_SA would leave the L2TP traffic
        # outside the negotiated policy and the tunnel would never come up.
        socket-default {
          use_ipv6 = no
        }

        stroke {
          secrets_file = ${stateDir}/ipsec.secrets
        }
      }
    }

    starter {
      config_file = ${stateDir}/ipsec.conf
    }
  '';
in
{
  boot.kernelModules = [ "l2tp_ppp" ];

  environment = {
    systemPackages = [
      strongswanWithIkev1
      commands
    ];

    etc."strongswan.conf".source = daemonConf;
  };

  systemd.tmpfiles.rules = [ "d ${stateDir} 0755 root root -" ];

  systemd.services = {
    strongswan = {
      description = "strongSwan IPsec daemon";
      wantedBy = [ "multi-user.target" ];
      wants = [ "network-online.target" ];
      after = [ "network-online.target" ];
      path = [
        pkgs.iproute2
        pkgs.iptables
        pkgs.kmod
        pkgs.util-linux
      ];
      unitConfig.ConditionPathExists = "${stateDir}/ipsec.conf";
      serviceConfig.ExecStart = "${strongswanWithIkev1}/sbin/ipsec start --nofork";
    };

    xl2tpd = {
      description = "xl2tpd L2TP client";
      wantedBy = [ "multi-user.target" ];
      wants = [ "network-online.target" ];
      after = [
        "network-online.target"
        "strongswan.service"
      ];
      unitConfig.ConditionPathExists = "${stateDir}/xl2tpd.conf";
      serviceConfig = {
        ExecStart = "${pkgs.xl2tpd}/bin/xl2tpd -D -c ${stateDir}/xl2tpd.conf -C /run/xl2tpd/l2tp-control";
        RuntimeDirectory = "xl2tpd";
      };
    };
  };
}
