# Install NixOS on a bare machine (booted from the NixOS USB installer) as a home server.
# ERASES the disk, only after you type its name. Usage:  curl -sL nvoitovych.github.io/i | sh
sudo env NIX_CONFIG='experimental-features = nix-command flakes' nix-shell -p gh git jq --run 'gh auth status >/dev/null 2>&1 || gh auth login -h github.com -p https -w; bash <(gh api -H "Accept: application/vnd.github.raw" repos/nvoitovych/nixos-config/contents/install.sh)' </dev/tty
