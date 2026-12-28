---
name: adopter-socle
description: Mettre un projet EXISTANT au niveau du socle DevOps — diagnostic de maturité (git, remote, CI, tests, secrets, docs, déploiement, exploitation), puis plan de mise à niveau par petites PR, sans réécriture. À utiliser quand l'utilisateur ouvre un projet existant qui n'a pas AGENTS.md / ARCHITECTURE.md / CI, ou demande d'auditer ou de professionnaliser un projet.
---

# Adopter le socle sur un projet existant

Références : `<chemin-du-socle>/AGENTS.md` et `<chemin-du-socle>/standards/`.

## 1. Diagnostic (lecture seule)

Remplir ce tableau en vérifiant, pas en supposant :

| Axe | Constat | Niveau (0 absent · 1 partiel · 2 conforme) |
|---|---|---|
| Git + remote privé, `main` protégée | | |
| Hygiène des branches (branches mortes, worktrees) | | |
| Secrets (`.gitignore`, `.env.example`, rien de sensible versionné) | | |
| Tests (existent, passent, limites visées) | | |
| Lint / format / types + hook | | |
| CI (quoi, verte ?) | | |
| Reproductibilité (lockfile, Docker/Compose) | | |
| Docs (README, AGENTS.md, ARCHITECTURE, RUNBOOK, ADR, CHANGELOG) | | |
| Déploiement + rollback documentés | | |
| Exploitation (santé, logs, alertes, sauvegarde testée) | | |

Lancer réellement les tests et le build s'ils existent ; noter ce qui échoue.

## 2. Plan de mise à niveau

Ordre par risque réel, pas par facilité :

1. Ce qui protège contre une perte : code sous Git + remote privé, secrets hors du dépôt.
2. Une CI minimale verte (même avec peu de tests) + protection de `main`.
3. `AGENTS.md` / `CLAUDE.md` du projet : commandes réelles, conventions, interdits.
4. `ARCHITECTURE.md` et `RUNBOOK.md` reconstruits à partir du code existant.
5. Tests sur les zones les plus risquées, puis montée progressive du plancher de couverture.
6. Déploiement reproductible + rollback, puis exploitation.

Chaque étape = une PR petite et vérifiable. Aucune réécriture d'un bloc. Le plan va dans `BLOQUANTS.md` / le plan des lots, et passe par le `pre-vol` avant exécution.

## 3. Présenter

Tableau de diagnostic, les 3 risques les plus graves, le plan ordonné, et ce qui exige l'humain (remote à créer, secrets à révoquer…). Attendre la validation avant d'exécuter.
