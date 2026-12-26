#!/bin/sh
# Applies the dotfiles without running the setup scripts. For CI only: it writes to $HOME.
set -eu
curl -fsLS https://get.chezmoi.io | sh -s -- -b /usr/local/bin -t v2.75.0
chezmoi init -S "$PWD" --promptString "Git user name=CI,Git email=ci@example.com,SSH public key for signing commits (empty to skip)=ssh-ed25519 test" \
  --promptInt "Battery charge limit in percent (0 to skip)=80"
chezmoi apply --exclude=scripts
chezmoi verify --exclude=scripts
for f in home/.chezmoiscripts/*.tmpl; do
  echo "checking $f"
  chezmoi execute-template < "$f" > /tmp/script.sh
  sh -n /tmp/script.sh
done
