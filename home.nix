{ config, pkgs, ... }:

{
    home.username = "akmal";
    home.homeDirectory = "/home/akmal";
    programs.git.enable = true;
    home.stateVersion = "26.05";
    programs.bash = {
      enable = true;
      shellAliases = {
          btw = "echo i use nixos,btw";
          k = "kubectl";
        };
      };
}


