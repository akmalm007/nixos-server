{
  modulesPath,
  lib,
  pkgs,
  ...
}:
let
  keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIyNIuS43iIfADlvlTeAVc3NRxNmj3o7aJ51CRNboYAx akmal@nixos-wsl"
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHayddk7X3QujGd+MBR5VGg0/hTsEUkrBkcXsiAjFzI+ akmalmaulana915@gmail.com"
  ];
in
{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
    (modulesPath + "/profiles/qemu-guest.nix")
  ];

  networking.hostName = "vps1";

  boot.loader.grub = {
    enable = true;
    efiSupport = true;
    efiInstallAsRemovable = true;
  };

  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      PermitRootLogin = "prohibit-password";
    };
  };

  environment.systemPackages = map lib.lowPrio [
    pkgs.curl
    pkgs.gitMinimal
    pkgs.vim
    pkgs.fastfetch
    pkgs.tmux
  ];

  users.users.root.openssh.authorizedKeys.keys = keys;

  users.users.akmal = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    openssh.authorizedKeys.keys = keys;
  };

  security.sudo.wheelNeedsPassword = false;

  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ 22 "http" "https" ];
    allowedUDPPorts = [ 27015 ];
  };

  services.nginx = {
    enable = true;
  };

  services.k3s = {
    enable = true;
    extraFlags = [
      "--write-kubeconfig-mode=644"
    ];
  };

  zramSwap.enable = true;

  system.stateVersion = "26.05";
}
