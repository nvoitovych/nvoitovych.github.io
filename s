# Bootstrap a NixOS machine from the private repo nvoitovych/nixos-config (docs/SERVER.md there).
# Usage on the machine:  curl -sL nvoitovych.github.io/s | sh
nix --extra-experimental-features 'nix-command flakes' shell nixpkgs#gh nixpkgs#git nixpkgs#jq -c bash -c 'gh auth status >/dev/null 2>&1 || gh auth login -h github.com -p https -w; bash <(gh api -H "Accept: application/vnd.github.raw" repos/nvoitovych/nixos-config/contents/bootstrap.sh)' </dev/tty
