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

  users.users.akmal = { 
    extraGroups = [
      "podman"
    ];
  };

}
