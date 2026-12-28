# agent-foundry — des règles de travail pour coder avec des agents IA, sans perdre le contrôle

Je suis étudiant en réseaux informatiques à Dakar et j'apprends en construisant. Ce dépôt rassemble le socle que j'utilise au quotidien pour mener mes projets avec des agents de code (Claude Code, Codex, Cursor…) : des standards courts, un squelette de projet, des skills et des rôles d'agents. Je le partage tel que je l'utilise, en toute humilité : ce n'est pas une méthode certifiée, c'est un cadre de travail qui m'aide à livrer proprement, et qui peut servir de point de départ à d'autres.

## Pour qui ?

- Développeurs (débutants ou non) qui travaillent avec un agent de code et veulent des garde-fous : cadrage avant de coder, CI verte obligatoire, secrets jamais exposés, preuves avant de dire « c'est fait ».
- Petites équipes ou solo qui veulent un squelette de projet réutilisable plutôt que repartir de zéro à chaque fois.

## Ce que contient le dépôt

| Dossier | Contenu |
|---|---|
| `AGENTS.md` | Les règles de base, au format ouvert lu par la plupart des agents de code. |
| `standards/` | 6 documents courts : cycle de vie, Git et revue, qualité et tests, CI/CD et exploitation, sécurité et secrets, agents et autorisations. |
| `templates/projet/` | Squelette de projet à copier : `AGENTS.md`, `ARCHITECTURE.md`, `RUNBOOK.md`, modèle d'ADR, hook `pre-push`, profils de permissions, `.env.example`… |
| `skills/` | 3 skills génériques : `cadrage` (phase 0 avant le code), `pre-vol` (autorisations groupées avant une longue session), `adopter-socle` (mettre un projet existant au niveau, par petits pas). |
| `agents/` | 7 rôles de sous-agents : architecte, builder, testeur, relecteur, sécurité, ops, rédacteur. |
| `adapters/` | Règle utilisateur prête à coller dans Cursor. |
| `install/` | Script PowerShell qui branche le socle dans les IA installées sur le poste (voir limites ci-dessous). |

Dans les skills, agents et adapters, les références au socle utilisent le placeholder `<chemin-du-socle>` : remplacez-le par le chemin réel de votre clone (le script d'installation le fait automatiquement pour les agents copiés).

## Démarrage rapide

1. Clonez ce dépôt là où vous rangez vos projets.
2. Lisez `AGENTS.md`, puis les standards qui correspondent à votre tâche du moment.
3. Pour un nouveau projet, copiez `templates/projet/` dedans et remplacez les `<…>` avant votre première session avec un agent.

## Comment l'adopter

1. Clonez ce dépôt (`agent-foundry`) où vous voulez, par exemple `~/agent-foundry`.
2. Lisez `AGENTS.md` et les standards qui vous concernent — tout est en français, volontairement court.
3. Pour un nouveau projet : copiez `templates/projet/` à la racine du projet et remplissez les `<…>`.
4. Pour un projet existant : suivez la skill `skills/adopter-socle/` (diagnostic, puis plan par petites PR).
5. Optionnel (Windows + PowerShell 7) : `install/install.ps1 -Check` montre ce qui serait branché dans Claude Code, Codex, Antigravity/Gemini et Cursor, sans rien écrire. Relancez sans `-Check` pour appliquer, `-Uninstall` pour tout retirer. Le contenu hors des blocs gérés n'est jamais modifié, et chaque fichier partagé modifié garde une copie `*.socle-backup`.

## Limites honnêtes

- Le script d'installation est pensé pour **Windows et PowerShell 7** (jonctions de dossiers) ; sur macOS/Linux, copiez les fichiers à la main — les standards, templates et skills, eux, sont portables.
- Tout est en **français** : c'est ma langue de travail.
- C'est un socle personnel devenu public, pas un produit : pas de support garanti, les conventions reflètent mes projets (GitHub Flow, Conventional Commits, CI GitHub Actions).
- Les profils de permissions du template sont un point de départ à adapter à votre projet, pas une politique de sécurité clé en main.

## Sécurité

Voir [`SECURITY.md`](SECURITY.md). En résumé : aucun secret dans ce dépôt, et si vous en trouvez un, signalez-le en privé.

## Licence

MIT — voir [`LICENSE`](LICENSE). Réutilisez, adaptez, partagez.

---

Abakar Oumar Adam — Dakar, Sénégal · Portfolio : <https://portfolio.digitaladams.eu> · Contact : portfolio@digitaladams.eu
