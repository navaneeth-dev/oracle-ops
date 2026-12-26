{ config, pkgs, ... }:
let
  version = "1.0.1";
  binary = pkgs.fetchurl {
    url = "https://github.com/navaneeth-dev/tdarr-bridge/releases/download/v${version}/tdarr-bridge-linux-amd64";
    hash = "sha256-1lzXS1i2wo+xxhnrEbck2OyaBTqQcx7Ex6HL/SQhNa0=";
  };
  bridge = pkgs.runCommand "tdarr-bridge-${version}" { } ''
    install -Dm755 ${binary} $out/bin/tdarr-bridge
  '';
  mapping = library: {
    inherit library;
    source = "/hostdzire/media/${library}";
    target = "/srv/nfs-data/oracle/media/${library}";
  };
in
{
  sops.secrets.tdarr-bridge-password = {
    sopsFile = ./tdarr-bridge.sops.yaml;
    key = "password";
    restartUnits = [ "tdarr-bridge.service" ];
  };

  networking.firewall.interfaces.tailscale0.allowedTCPPorts = [ 5004 ];

  systemd.services.tdarr-bridge = {
    description = "Forward Radarr and Sonarr library changes to Tdarr";
    wantedBy = [ "multi-user.target" ];
    after = [ "tdarr-configure.service" ];
    environment = {
      LISTEN_ADDR = "0.0.0.0:5004";
      TDARR_URL = "http://127.0.0.1:8265";
      STATE_DIR = "/var/lib/tdarr-bridge";
      MAPPINGS_JSON = builtins.toJSON (map mapping [ "movies" "tv" ]);
    };
    serviceConfig = {
      ExecStart = "${bridge}/bin/tdarr-bridge";
      Restart = "on-failure";
      RestartSec = "5s";
      LoadCredential = "password:${config.sops.secrets.tdarr-bridge-password.path}";
      Environment = "WEBHOOK_PASSWORD_FILE=%d/password";
      DynamicUser = true;
      StateDirectory = "tdarr-bridge";
      StateDirectoryMode = "0700";
      NoNewPrivileges = true;
      ProtectSystem = "strict";
      ProtectHome = true;
      PrivateTmp = true;
      PrivateDevices = true;
      IPAddressDeny = "any";
      # Oracle pods reach this host as the production node's tailnet address.
      IPAddressAllow = [ "localhost" "100.92.137.3/32" ];
    };
  };
}
