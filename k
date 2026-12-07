# Let me (and my agents) in: add my SSH public keys to this user's authorized_keys. Idempotent.
# Usage on any Linux or Mac:  curl -sL nvoitovych.github.io/k | sh
# Public keys only. NixOS servers get the same keys from nixos-config (modules/users.nix).
set -e
mkdir -p "$HOME/.ssh" && chmod 700 "$HOME/.ssh"
f="$HOME/.ssh/authorized_keys"; touch "$f" && chmod 600 "$f"
while read -r k; do
  [ -n "$k" ] || continue
  grep -qF "$(echo "$k" | cut -d' ' -f2)" "$f" || { echo "$k" >> "$f"; echo "added: $(echo "$k" | cut -d' ' -f3-)"; }
done <<'KEYS'
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIbB6ltU9e7FDo8O1SMoO2VK3i5KQjMkYErbsanySPFI ssh/id_ed25519
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHPXL6VOy1gX8iL21KFLLclezrUzfba4klz4lhciOcOB claude-mac-to-tiny
KEYS
echo "ok: $(whoami)@$(hostname) has my keys"
