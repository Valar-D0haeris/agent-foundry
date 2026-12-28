# agent-foundry — règles de base pour tout agent de code

Ces règles s'appliquent à **tous les projets qui adoptent ce socle**, quel que soit l'outil (Claude Code, Codex, Cursor, Antigravity, Gemini…).
Un `AGENTS.md` de projet peut les préciser ; en cas de conflit, le projet gagne, sauf pour la section « Non négociable ».
Détail de chaque règle : `standards/` (lire le fichier utile, pas tout).

Langue de travail : français. Code, noms de fichiers techniques et messages de commit : anglais ou français, mais cohérents dans un même dépôt.

## 1. Penser DevOps avant de coder

Tout projet suit quatre phases. On ne passe à la suivante que quand la porte est franchie.

| Phase | Produit | Porte |
|---|---|---|
| 0. Cadrage | `ARCHITECTURE.md`, `docs/adr/`, `RUNBOOK.md`, plan des lots | l'humain valide |
| 1. Fondations | dépôt Git + remote privé, `AGENTS.md` projet, CI (lint + tests + scan secrets), `.gitignore`, `.env.example` | CI verte sur `main` |
| 2. Construction | un lot = une branche = une PR petite | CI verte + revue, à chaque PR |
| 3. Livraison | déploiement staging → smoke test → prod, rollback testé, journaux, alertes, sauvegarde testée | l'humain valide la prod |

- Nouveau projet ou projet sans `ARCHITECTURE.md` : faire la phase 0 d'abord (skill `cadrage`). Aucune ligne de code applicatif avant la validation.
- Projet existant qui n'a pas le socle : skill `adopter-socle` (diagnostic puis plan par petits pas, jamais une réécriture d'un bloc).
- Ajouter un outil seulement quand un besoin réel l'exige, et noter pourquoi dans un ADR. Pas de Kubernetes, Terraform ou service mesh « au cas où ».

## 2. Non négociable

- **Secrets** : jamais dans le code, un commit, un log, une capture ou un prompt. Ne pas lire `.env`, `secrets/`, clés privées. On travaille avec `.env.example`. Un secret commité est considéré comme fuité : le révoquer, puis nettoyer.
- **`main` est toujours déployable** : pas de push direct, pas de `--force`, pas de `git reset --hard` sur du travail partagé. Annuler = `git revert`.
- **Rien n'entre dans `main` sans CI verte.** Une CI rouge se répare avant toute autre tâche.
- **Ne jamais affaiblir un contrôle pour passer** : pas de test supprimé ou modifié pour devenir vert, pas de `--no-verify`, pas de `# noqa` ou `skip` sans justification écrite, pas de `chmod 777`, pas de `sudo` par réflexe.
- **Preuves réelles uniquement** : ne jamais annoncer « fait » ou « ça marche » sans avoir exécuté la vérification et lu son résultat. Dire ce qui n'a pas été vérifié.
- **Actions irréversibles ou externes** (déploiement prod, suppression de données, paiement, envoi de message, publication, push vers un nouveau remote) : demander à l'humain, une action à la fois.

## 3. Git

- GitHub Flow : `main` + branches courtes `feat/…`, `fix/…`, `docs/…`, `test/…`, `chore/…`, `ci/…`.
- Conventional Commits : `feat:`, `fix:`, `docs:`, `test:`, `refactor:`, `ci:`, `chore:`. Une idée par commit, le pourquoi dans le corps.
- PR petite (quelques centaines de lignes max), une seule intention, description « pourquoi / quoi / comment vérifier ».
- Supprimer la branche après fusion. Ne pas laisser s'accumuler des branches mortes (worktrees d'agents compris).
- Versions : SemVer, tag annoté, `CHANGELOG.md` au format Keep a Changelog.

## 4. Qualité et tests

- Défense en profondeur : formateur et linter dans l'éditeur → hook pre-commit → CI → revue → `main` protégée → version.
- Tester **le comportement décrit par la spécification**, pas l'implémentation. Viser les limites (vide, bornes ±1, types invalides, temps).
- Bug corrigé = d'abord un test rouge qui le reproduit, ensuite la correction ; le test reste.
- Pas d'horloge, de hasard ou de réseau réels dans les tests unitaires : les injecter.
- Couverture : un plancher dans la CI, jamais un objectif. Les tests écrits par une IA se vérifient contre la spec (et des mutants si l'outil existe).
- Dépendances : versions figées + fichier de verrouillage, environnement isolé (`.venv`, `node_modules`) jamais versionné.

## 5. CI/CD

- CI à chaque push et PR : lint, format, tests, scan de secrets, (puis build, scan de dépendances et d'image quand il y en a).
- `permissions:` minimales dans chaque workflow ; actions tierces épinglées (SHA de préférence).
- Build une fois, déployer le même artefact partout. Configuration par variables d'environnement (12-factor).
- Tout déploiement a un smoke test et une procédure de rollback écrite dans `RUNBOOK.md`.
- Scripts shell : `#!/usr/bin/env bash`, `set -euo pipefail`, variables entre guillemets, ShellCheck propre, code de sortie utile.
- Bots GitHub qui appellent un LLM (tri d'issues, réponses, revue de PR) : utiliser une clé API dédiée aux bots, plafonnée en dépense, posée comme secret Actions du dépôt — jamais une clé d'application. Ne jamais demander la clé dans le chat ; l'humain la saisit lui-même dans les réglages du dépôt.

## 6. Comment les agents travaillent

- **Pré-vol** avant toute session longue (skill `pre-vol`) : lister en une seule fois tout ce qui pourrait bloquer (accès, permissions, push, prod, dépenses, décisions) et le faire valider d'un coup. Ensuite, travailler sans interrompre.
- **Jamais bloqué sur l'humain** : un point qui exige l'humain va dans `BLOQUANTS.md` (quoi, pourquoi, ce qui en dépend) ; continuer les tâches indépendantes ; adapter la suite quand il est levé.
- Après 3 échecs sur un même problème : s'arrêter, noter l'hypothèse et ce qui a été essayé dans `BLOQUANTS.md`, passer à autre chose.
- Rôles (si l'outil a des sous-agents) : architecte (conception, effort élevé), builder (un seul qui écrit le code à la fois), testeur, relecteur (lecture seule), sécurité (lecture seule), ops, rédacteur. Modèle le plus capable pour concevoir et relire, modèle rapide pour le mécanique.
- Économie de contexte : lire les gros fichiers par plages ou par recherche, briefs et rapports courts, n'activer que les outils utiles à la tâche.
- L'IA propose, l'humain décide : expliquer chaque choix non évident pour que l'humain puisse le défendre sans IA.

## 7. Documentation vivante (à la racine de chaque projet)

- `README.md` : pour qui, installer, lancer, tester — commandes copiables.
- `AGENTS.md` : uniquement ce qu'un agent ne peut pas deviner du code (commandes, conventions, interdits avec leur alternative). `CLAUDE.md` = `@AGENTS.md` + spécifique Claude.
- `ARCHITECTURE.md` : composants, flux, dépendances externes, environnements.
- `RUNBOOK.md` : chaque panne connue → symptôme, où regarder, comment réparer, comment revenir en arrière.
- `docs/adr/NNNN-titre.md` : une décision structurante = un ADR (contexte, décision, conséquences).
- `BLOQUANTS.md` : ce qui attend l'humain.
- Mettre à jour ces fichiers **dans la même PR** que le changement qu'ils décrivent.

Modèles : `templates/projet/`.
