# 02 — Git, PR et revue

## Branches

- GitHub Flow : `main` toujours déployable, une branche courte par changement.
- Préfixes : `feat/`, `fix/`, `docs/`, `test/`, `refactor/`, `ci/`, `chore/`. Minuscules et tirets.
- Une branche vit quelques heures à quelques jours. Fusionnée = supprimée (`git branch -d`, worktree retiré).
- Avant de pousser : `git fetch` puis regarder `git log --oneline main..origin/main`.
- Push refusé : `git pull`, résoudre, tester, pousser. Jamais `--force` sur une branche partagée (`--force-with-lease` seulement sur sa propre branche de PR, jamais sur `main`).

## Commits

- Conventional Commits : `type(portée): résumé à l'impératif` (≈ 50 caractères), corps = pourquoi.
- `fix:` → correctif, `feat:` → mineur, `feat!:` ou `BREAKING CHANGE:` → majeur.
- Un commit = une idée, qui compile et passe les tests. Le test rouge d'un bug et sa correction peuvent être deux commits.

## Pull Request

- Titre = intention. Corps : **Pourquoi**, **Quoi**, **Comment vérifier**, liste de contrôle (tests, CHANGELOG, docs, aucun secret).
- Petite, une seule intention. En brouillon tant qu'elle n'est pas prête. Jamais de revue sur CI rouge.
- Mode de fusion par défaut : squash (historique lisible) ; merge commit si l'historique rouge → vert doit rester visible.

## Revue

Ordre de lecture : conception → comportement (limites) → tests (échoueraient-ils si le code était faux ?) → lisibilité → sécurité → docs.
Commentaires au format Conventional Comments : `praise:`, `issue (blocking):`, `suggestion (non-blocking):`, `question:`, `nitpick:`.
On approuve dès que la PR améliore l'état du code, même imparfaite.

## Protection de `main`

Sur un compte gratuit avec un dépôt privé, la protection de branche GitHub n'est pas disponible. Garde-fous : hook `pre-push` du modèle (refuse un push direct sur `main`), permissions des agents qui interdisent `git push origin main`, fusion uniquement par PR à CI verte.

Si un jour le plan le permet, ruleset GitHub : PR obligatoire, check CI obligatoire (nom de job stable), pas de force-push, pas de suppression. Approbation humaine obligatoire si le projet a plusieurs contributeurs.

## Versions

SemVer (`0.y.z` tant que l'API bouge). Tag annoté `vX.Y.Z` poussé explicitement, Release GitHub = tag + extrait du CHANGELOG. On ne déplace jamais un tag publié.
