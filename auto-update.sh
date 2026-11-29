#!/bin/bash

set -e

git add .

git commit -am "feat: new feature $(date +%F%H%M)"

git push origin main

# ssh

ssh -t vps1 '
cd /home/akmal/nixos-server
git pull origin main
sudo nixos-rebuild switch --flake .#vps1
'
