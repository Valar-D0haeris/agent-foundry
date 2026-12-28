# 01 — Cycle de vie d'un projet

## Phase 0 — Cadrage (aucun code applicatif)

Objectif : connaître le projet de bout en bout avant d'écrire la première ligne, comme un senior.

À produire (modèles dans `templates/projet/`) :

1. **Besoin** : qui l'utilise, pour quoi faire, ce qui est hors périmètre. Critères d'acceptation vérifiables.
2. **Contraintes** : budget, hébergement imposé, données sensibles (personnelles, financières, santé), délais, compétences.
3. **Architecture** (`ARCHITECTURE.md`) : composants, flux de données, dépendances externes (API, paiement, e-mail), stockage, environnements (local, staging, prod), schéma.
4. **Profil de projet** : choisir le plus simple qui tient (voir tableau plus bas).
5. **Exigences non fonctionnelles** : disponibilité visée (SLO), volume, temps de réponse, sauvegarde (RPO/RTO), sécurité.
6. **Menaces** : pour chaque entrée externe et chaque secret, ce qui peut mal tourner (STRIDE léger).
7. **Pannes prévisibles** (`RUNBOOK.md`) : pour chaque composant et dépendance, symptôme, détection, réparation, rollback.
8. **Décisions** (`docs/adr/`) : un ADR par choix structurant (stack, hébergement, base de données, auth).
9. **Plan des lots** : lots indépendants autant que possible, chacun livrable et testable seul, ordonnés par risque (le plus incertain d'abord).

Porte : l'humain relit et valide. Ses réponses deviennent des ADR.

## Phase 1 — Fondations

- `git init`, remote **privé**, `git config core.hooksPath .githooks` (le hook `pre-push` du modèle refuse tout push direct sur `main`). Protection de branche GitHub en plus si le plan le permet (payante sur dépôt privé).
- Squelette : `README.md`, `AGENTS.md`, `CLAUDE.md`, `.gitignore`, `.gitattributes`, `.env.example`, `CHANGELOG.md`, modèle de PR.
- Outils : formateur, linter, framework de test, hook pre-commit, environnement reproductible (lockfile ; Compose si plusieurs services).
- CI minimale : lint + format + tests + scan de secrets (gitleaks). Un test « hello » qui passe, puis rouge volontaire, puis vert : la CI sait dire non.
- `healthcheck`/smoke test dès qu'il y a un service.

Porte : CI verte sur `main`.

## Phase 2 — Construction

Pour chaque lot : branche → test rouge → code → CI verte → revue (agent relecteur, puis humain si la PR touche sécurité, données ou prod) → fusion → mise à jour des docs dans la même PR.

## Phase 3 — Livraison et exploitation

- Staging identique à la prod (même image, autre config), smoke test automatique après déploiement.
- Rollback écrit et **essayé une fois** avant la première vraie prod.
- Journaux structurés, une métrique de santé, une alerte qui arrive à l'humain, sauvegarde + restauration testée.
- Incident → post-mortem sans blâme → une règle, un test ou une alerte de plus (le socle apprend).

## Profils de projet

| Profil | Exemple | Point de départ |
|---|---|---|
| Site statique / vitrine | Astro, Cloudflare Pages | CI build + lint + Lighthouse, déploiement par la plateforme |
| App web fullstack | Next.js + base managée | CI lint/types/tests/e2e, previews par PR, migrations versionnées |
| API / service | FastAPI, Go | Docker, Compose, CI build d'image, VPS ou PaaS, healthcheck |
| Monorepo | pnpm + Turbo | CI par paquet modifié, versions communes |
| Scripts / automatisation / contenu | Python, ffmpeg | lint + tests des fonctions pures, exécution reproductible |

Choisir le profil le plus simple ; on monte d'un cran quand un besoin réel l'impose (ADR).
