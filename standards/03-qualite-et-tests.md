# 03 — Qualité et tests

## Qualité = correct, fiable, maintenable, sûr

Une barrière ne suffit pas, on les empile (modèle du fromage suisse) :

| Où | Quand | Quoi |
|---|---|---|
| Éditeur | en tapant | formateur, linter, types |
| Hook pre-commit | avant chaque commit | format, lint rapide, gitleaks sur les fichiers indexés |
| CI | chaque push / PR | tout : lint, types, tests, couverture, smoke, scans |
| Revue | avant fusion | conception, limites, pertinence des tests |
| `main` protégée | à la fusion | seulement si tout est vert |

Un hook se contourne, la CI non : la CI est la référence.

## Outils par défaut (à adapter par profil, versions figées)

- Python : `uv` (lockfile), Ruff (lint + format), mypy ou Pyright, pytest (ou unittest), coverage avec `branch = true`.
- TypeScript : pnpm, ESLint, Prettier (ou Biome), `tsc --noEmit`, Vitest, Playwright pour l'e2e.
- Go : `gofmt`, `go vet`, golangci-lint, `go test -race`.
- Bash : ShellCheck, `set -euo pipefail`.
- Hook : `pre-commit` (framework) ou `lefthook`.

## Écrire un bon test

- F.I.R.S.T. : rapide, indépendant, reproductible, auto-vérifiant, écrit en même temps que le code.
- Arrange / Act / Assert ; un nom qui dit la règle testée.
- Classes d'équivalence + les deux côtés de chaque limite (ex. 4, 5, 80, 81 pour « 5 à 80 »), chaîne vide, `None`, mauvais type.
- Injecter l'heure, le hasard (graine fixe) et le réseau. Doublures seulement pour ce qui est lent, externe ou coûteux.
- Un test qui n'a jamais été rouge n'a rien prouvé : le voir échouer une fois.
- Test instable (flaky) : on le répare ou on l'isole avec un ticket, jamais ignoré.

## Pyramide

Beaucoup d'unitaires (ms), quelques tests d'intégration (vraie base / vrai serveur HTTP local), un smoke test par service, peu de bout en bout.

## Couverture et mutation

- Plancher dans la CI (`fail_under`), monté progressivement, jamais baissé sans ADR.
- La couverture montre le code **non** testé ; elle ne prouve pas que le code testé est juste.
- Pour la logique métier critique : tests de mutation (mutmut, Stryker) ou tests de propriétés (Hypothesis, fast-check).

## Tests écrits par une IA

Les confronter à la spécification (limites visées ? reproductibles ? contredisent-ils la spec ?). Un test faux est pire qu'un test absent : il protège le bug. Ne jamais modifier la valeur attendue pour faire passer un test sans relire la spec.

## Dette technique

Toute dette volontaire est notée (TODO avec ticket ou ADR). Les tests passent **avant** un refactor.
