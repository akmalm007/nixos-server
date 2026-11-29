{ config, pkgs, ... }:

{
    home.username = "akmal";
    home.homeDirectory = "/home/vps1";
    programs.git.enable = true;
    home.stateVersion = "26.05";
    programs.bash = {
        shellAliases = {
            btw = "echo i use nixos,btw";
        };
    };
}


