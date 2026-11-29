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
    programs.vim = {
        defaultEditor = true;
        enable = true;
        extraConfig = ''
            filetype plugin indent on
            set expandtab
            set shiftwidth=4
            set softtabstop=4
            set tabstop=4
            set number
            set relativenumber
            set smartindent
            set showmatch
            set backspace=indent,eol,start
            syntax on
        '';
    };
}


