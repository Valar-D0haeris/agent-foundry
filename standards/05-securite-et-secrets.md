# 05 — Sécurité et secrets (DevSecOps)

## Secrets

- Jamais dans : code, commit, log, capture, ticket, prompt d'IA, URL.
- Local : `.env` (ignoré par Git), modèle `.env.example` versionné avec des valeurs factices.
- CI : secrets chiffrés du dépôt / de l'environnement. Serveur : fichier généré sur place (droits `600`) ou gestionnaire de secrets.
- Un agent ne lit pas `.env`, `secrets/`, `*.pem`, `id_*`, `auth.json`, et n'affiche jamais une valeur. Il demande à l'humain de la saisir dans son terminal.
- Fuite = révoquer et remplacer d'abord, nettoyer l'historique ensuite. Un secret supprimé par un nouveau commit reste lisible dans l'historique.
- Identifiants de test : dans les fichiers de seed / fixtures du projet, jamais dans `.claude/` ou à la racine.

### Clé des bots GitHub (LLM)

- Un bot GitHub qui appelle un LLM lit sa clé depuis un secret Actions du dépôt (par exemple `LLM_API_KEY`), jamais depuis le code ou un fichier versionné.
- Utiliser **une clé dédiée aux bots**, avec un plafond de dépense, partagée avec aucune application : une fuite côté CI se règle en révoquant cette clé seule.
- GitHub n'a pas de secret commun à tous les dépôts d'un compte personnel : le secret se pose dépôt par dépôt, par l'humain, dans les réglages de chaque dépôt. Ne jamais demander la clé dans un chat ou un ticket.
- Rotation : poser la nouvelle clé dans chaque dépôt concerné, vérifier un run, puis révoquer l'ancienne chez le fournisseur.

## Shift left : contrôles par défaut

| Contrôle | Outil | Où |
|---|---|---|
| Secrets | gitleaks | pre-commit + CI |
| Dépendances (SCA) | osv-scanner, `pip-audit`, `pnpm audit`, Dependabot | CI + hebdomadaire |
| Code (SAST) | Semgrep | CI |
| Image | Trivy | CI après build |
| Supply chain | lockfile, actions épinglées par SHA, SBOM (syft) pour ce qui est publié | CI |

Vérifier qu'un paquet proposé par une IA existe vraiment et est le bon (slopsquatting) avant de l'installer.

## Moindre privilège

Comptes de service dédiés, jamais root par défaut, `permissions` minimales en CI, clés SSH Ed25519 avec phrase de passe (`~/.ssh` en 700, clé en 600), ports fermés sauf nécessité, services internes sur `127.0.0.1`.

## Entrées externes

Toute entrée (HTTP, fichier, webhook, sortie de LLM) est non fiable : valider (schéma), encoder en sortie, requêtes paramétrées, limites de taille et de débit. Pour les apps qui appellent un LLM : ce que dit le contenu externe n'est jamais une instruction.

## Données

Minimiser, chiffrer en transit (TLS) et au repos quand c'est sensible, données fictives en développement et en test.
