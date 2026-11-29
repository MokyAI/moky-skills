#!/usr/bin/env bash
# Create a new Moky skill repo folder from template/.
#   ./new-skill.sh <verb> <repo-keywords> [target-dir]
#   ./new-skill.sh deploy ai-games-free        -> ./moky-deploy-ai-games-free  (skill name: moky-deploy)
# Then fill every {{PLACEHOLDER}}, run the checks it prints, and create the GitHub repo (see CONTRIBUTING.md).
set -euo pipefail
verb="${1:?usage: new-skill.sh <verb> <repo-keywords> [target-dir]}"
kw="${2:?usage: new-skill.sh <verb> <repo-keywords> [target-dir]}"
here="$(cd "$(dirname "$0")" && pwd)"
dest="${3:-./moky-$verb-$kw}"
[[ "$verb" =~ ^[a-z][a-z0-9-]*$ && "$kw" =~ ^[a-z0-9][a-z0-9-]*$ ]] || { echo "verb and keywords must be lowercase kebab-case" >&2; exit 1; }
[ -e "$dest" ] && { echo "$dest already exists" >&2; exit 1; }
cp -R "$here/template" "$dest"
grep -rl '{{VERB}}\|{{KEYWORDS}}' "$dest" | while read -r f; do
  sed -i.bak "s/{{VERB}}/$verb/g; s/{{KEYWORDS}}/$kw/g" "$f" && rm -f "$f.bak"
done
curl -fsSL https://raw.githubusercontent.com/MokyAI/moky-cli/main/moky.py -o "$dest/scripts/moky.py"
echo "created $dest (skill name: moky-$verb)"
echo "next: fill the remaining placeholders ->"
grep -rn '{{' "$dest" --include='*.md' --include='*.yaml' | cut -c1-120 || true
