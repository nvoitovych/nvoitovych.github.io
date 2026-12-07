# Join this machine to my tailnet (free Tailscale plan). Idempotent.
# Usage on any Linux or Mac:  curl -sL nvoitovych.github.io/t | sh
# Without a browser: TS_AUTHKEY=tskey-... before sh. NixOS: use nvoitovych.github.io/s instead.
set -e
case "$(uname)" in
  Darwin)
    [ -d /Applications/Tailscale.app ] || { eval "$(/opt/homebrew/bin/brew shellenv)"; brew install --cask tailscale-app; }
    open -a Tailscale
    echo "Tailscale app opened: log in from the menu bar icon (same account)."
    ;;
  Linux)
    if [ -e /etc/NIXOS ]; then echo "NixOS: run  curl -sL nvoitovych.github.io/s | sh"; exit 1; fi
    command -v tailscale >/dev/null || curl -fsSL https://tailscale.com/install.sh | sh
    if ! tailscale status >/dev/null 2>&1; then
      if [ -n "${TS_AUTHKEY:-}" ]; then sudo tailscale up --ssh --auth-key="$TS_AUTHKEY"
      else sudo tailscale up --ssh </dev/tty; fi
    fi
    echo "on the tailnet as $(tailscale status --self --peers=false | awk 'NR==1{print $2}') ($(tailscale ip -4 | head -1))"
    ;;
esac
