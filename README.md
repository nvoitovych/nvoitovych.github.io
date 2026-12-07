Bootstrap shortcuts for my machines. The repos they fetch are private (you need my GitHub login);
`k` and `t` are self-contained.

| Command | What |
|---|---|
| `curl -sL nvoitovych.github.io/m \| sh` | **Mac**: apps, tools, configs, secrets (nvoitovych/dotfiles, `make init`) |
| `curl -sL nvoitovych.github.io/s \| sh` | **NixOS server**: config from nvoitovych/nixos-config, Tailscale, Orca |
| `curl -sL nvoitovych.github.io/i \| sh` | **Bare machine** booted from the NixOS USB: install NixOS as a server (erases the disk after you type its name) |
| `curl -sL nvoitovych.github.io/t \| sh` | **Any Linux/Mac** into the tailnet |
| `curl -sL nvoitovych.github.io/k \| sh` | **Any Linux/Mac**: add my SSH public keys to this user |

All of them are idempotent: re-running changes nothing that is already in place.
