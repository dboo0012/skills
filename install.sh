#!/usr/bin/env bash
# Set up this hub on a machine:
#   git clone https://github.com/dboo0012/skills ~/github/skills && ~/github/skills/install.sh [--profile lean]
set -euo pipefail
hub="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$HOME/.local/bin" "$HOME/dev-notes"
ln -sfn "$hub/bin/clank" "$HOME/.local/bin/clank"
rm -f "$HOME/.local/bin/skills-sync"
printf '#!/usr/bin/env bash\nexec "%s/bin/clank" link "$@"\n' "$hub" > "$HOME/.local/bin/skills-sync"
chmod +x "$HOME/.local/bin/skills-sync"
"$hub/bin/clank" link "$@"
if command -v systemctl >/dev/null && systemctl --user show-environment >/dev/null 2>&1; then
  mkdir -p "$HOME/.config/systemd/user"
  ln -sfn "$hub/systemd/clank-gc.service" "$HOME/.config/systemd/user/clank-gc.service"
  ln -sfn "$hub/systemd/clank-gc.timer" "$HOME/.config/systemd/user/clank-gc.timer"
  systemctl --user daemon-reload
  systemctl --user enable --now clank-gc.timer
fi
"$hub/bin/clank" doctor
