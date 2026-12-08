#!/usr/bin/env bash
# Builds Swarr and uploads it to the Homedroid phone at ~/www/swaar
# (served as https://wedev.dpdns.org/swaar/). Only that folder is replaced.
set -euo pipefail
HOST=192.168.1.41
PORT=8022
KEY=~/.ssh/homedroid_deploy
SSH="ssh -i $KEY -p $PORT -o BatchMode=yes"

cd "$(dirname "$0")"
npm run build

$SSH $HOST 'mkdir -p ~/www/swaar && rm -rf ~/www/swaar/* '
scp -i $KEY -P $PORT -o BatchMode=yes -r dist/. $HOST:www/swaar/
echo "Deployed: https://wedev.dpdns.org/swaar/"
