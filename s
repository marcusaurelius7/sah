#!/usr/bin/env bash
# Pune în repo-ul sah secretele pentru deploy, cu cheia comună din Codespace-ul de la Bifă.
set -euo pipefail
R=marcusaurelius7/sah; S=2.29.141.182; K=/workspaces/.ssh/github-deploy
[ -f "$K" ] || { echo "Nu găsesc $K. Rulează în Codespace-ul de la Bifă (to-do-app)." >&2; exit 1; }
unset GITHUB_TOKEN
if ! gh auth status -h github.com >/dev/null 2>&1; then
  echo "→ Conectare la GitHub: notează codul afișat și introdu-l la github.com/login/device"
  gh auth login -h github.com -p https -w
fi
gh secret set SSH_KEY -R $R < "$K"
gh secret set KNOWN_HOSTS -R $R --body "$(ssh-keyscan -t ed25519 $S 2>/dev/null)"
gh secret set DEPLOY_HOST -R $R --body "root@$S"
gh secret list -R $R
echo "✓ Gata"
