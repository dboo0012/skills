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
"$hub/bin/clank" doctor
