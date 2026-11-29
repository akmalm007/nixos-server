{
  modulesPath,
  lib,
  pkgs,
  ...
}:
{
  virtualisation.podman = {
    enable = true;
    dockerCompat = true; 
    defaultNetwork.settings.dns_enabled = true; 
  };

  virtualisation.oci-containers = {
    backend = "podman";
    containers.l4d2-server = {
      image = "docker.io/akmalm007/l4d2:latest";
      ports = [ "27015:27015/udp" ];
      volumes = [ "/var/lib/l4d2:/home/steam/l4d2" ];
      hostname = "l4d2-server";
      autoStart = true;
    };
  };

  systemd.services.podman-l4d2-server.serviceConfig.TimeoutStartSec = 1200;

  # create the data directory (match the UID the container's steam user runs as, usually 1000)
  systemd.tmpfiles.rules = [ "d /var/lib/l4d2 0755 1000 1000 -" ];

  users.users.akmal = { 
    extraGroups = [
      "podman"
    ];
  };

}
