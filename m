# Bootstrap a Mac from the private repo nvoitovych/dotfiles (README there).
# Usage:  curl -sL nvoitovych.github.io/m | sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)" </dev/tty; eval "$(/opt/homebrew/bin/brew shellenv 2>/dev/null || /usr/local/bin/brew shellenv)"; command -v gh >/dev/null || brew install gh; gh auth status -h github.com >/dev/null 2>&1 || gh auth login -h github.com -p https -w </dev/tty; /bin/bash -c "$(gh api -H 'Accept: application/vnd.github.raw' repos/nvoitovych/dotfiles/contents/install.sh)" </dev/tty
