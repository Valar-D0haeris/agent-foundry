# 06 — Agents, modèles et autorisations

## Rôles

| Rôle | Fait | Ne fait pas | Modèle / effort (Claude) |
|---|---|---|---|
| architecte | phase 0, ADR, découpage en lots, choix d'outils | écrire le code applicatif | Opus, effort haut |
| builder | implémente **un** lot sur sa branche, avec ses tests | changer l'architecture sans ADR | Sonnet, effort moyen |
| testeur | tests de limites, régression, e2e, mutants | modifier le code de production | Sonnet, effort moyen |
| relecteur | revue d'une PR / d'un diff, lecture seule | corriger lui-même | Opus, effort moyen |
| securite | secrets, dépendances, config, surfaces d'entrée, lecture seule | exploiter quoi que ce soit | Sonnet, effort moyen |
| ops | Docker, CI, déploiement, runbook, sauvegardes | déployer en prod sans accord | Sonnet, effort moyen |
| redacteur | README, CHANGELOG, docs, ADR mis au propre | inventer un comportement non vérifié | Haiku |

Équivalents ailleurs : Codex / Cursor / Antigravity n'ont pas tous des sous-agents ; le même découpage s'applique alors en **étapes successives** dans une seule session.

## Règles d'orchestration

- Un seul agent écrit du code à la fois. Au plus deux agents en parallèle, en lecture seule (relecture, contrôles).
- Briefs courts : objectif, fichiers concernés, définition de « fini », commande de vérification.
- Le modèle le plus capable conçoit et relit ; le modèle rapide fait le mécanique (installation, scripts, rendus, lots répétitifs).
- Une sous-session (session séparée) seulement pour un travail de plusieurs heures, qui doit vivre sur sa propre branche, ou que l'humain veut suivre lui-même ; on l'archive une fois rendue.
- Chaque agent rend un rapport court : ce qui a été fait, comment c'est vérifié, ce qui ne l'est pas.

## Pré-vol : autorisations groupées

Avant toute session longue (ou sans surveillance), **avant** de commencer :

1. Lister tout ce qui pourrait arrêter le travail : accès (VPS, clés, comptes), commandes qui demandent une permission, pushes, fusions de PR, migrations, installations, dépenses, décisions produit.
2. Présenter la liste **en une seule fois**, une case par point (questionnaire à choix multiples).
3. Ce qui est accepté → profil de permissions du projet (voir plus bas), posé par l'humain.
4. Ce qui est refusé ou exige l'humain → `BLOQUANTS.md`. Le travail se poursuit sans ces points.
5. Ensuite : zéro interruption, sauf action irréversible non couverte.

## Ne jamais bloquer sur l'humain

Quand un point exige l'humain en cours de route : l'écrire dans `BLOQUANTS.md` (quoi, pourquoi, ce qui en dépend, ce qui a été fait en attendant), passer à la tâche indépendante suivante, et replanifier la suite dès que le point est levé.

## Profils de permissions (Claude Code)

Trois niveaux, à copier dans `.claude/settings.json` du projet (versionné) ou `.claude/settings.local.json` (personnel). Les fichiers prêts à copier sont dans `templates/projet/.claude/`.

- **lecture** : lire, chercher, lancer tests et linters.
- **dev** : lecture + écrire dans le dépôt, gestionnaires de paquets, Git local (commit, branche), Docker local.
- **infra** : dev + `git push` sur des branches non protégées, `gh pr create`, commandes de déploiement **staging** documentées (Makefile).

Toujours interdits (deny) : lire `.env*`/`secrets/`/clés, `git push --force`, `git reset --hard`, `rm -rf` hors du projet, `sudo`, `curl | sh`. Toujours demandés (ask) : push sur `main`, déploiement prod, suppression de données, publication.

Un agent ne modifie jamais lui-même ses propres permissions : c'est l'humain qui pose le profil, une fois.
