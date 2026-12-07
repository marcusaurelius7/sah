# Șah: Vlad vs Vali

Scorul partidelor daily de pe Chess.com: **https://vladvsvali.sidedesk.eu**

La fiecare 3 ore, `.github/workflows/update.yml` rulează `scripts/fetch.py`, care trage partidele din API-ul public Chess.com în `site/data.json`, apoi pune folderul `site/` pe server. Pentru o actualizare imediată: Actions → Actualizează scorul → Run workflow.

## Server

Același server Hetzner ca Bifă, HoB Tour și Marti22, dar separat: `/opt/sah`, nginx pe `127.0.0.1:8091`.
Caddy-ul de pe server face HTTPS și trimite cererile la nginx. Blocul Caddy stă în `Caddyfile` din repo;
deploy-ul îl include în `/etc/caddy/Caddyfile` cu o linie `import`.
DNS: înregistrare **A** `vladvsvali` → IPv4-ul serverului, în Porkbun (sidedesk.eu).
Secrete în repo (aceleași ca la HoB Tour): `SSH_KEY`, `KNOWN_HOSTS`, `DEPLOY_HOST`.

> Până în decembrie 2026, pagina era pe GitHub Pages, la marcusaurelius7.github.io/sah. Adresa aceea trimite acum aici.
