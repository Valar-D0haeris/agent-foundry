---
name: cadrage
description: Phase 0 du socle DevOps — cartographier et architecturer un projet AVANT d'écrire du code (besoin, architecture, environnements, menaces, pannes prévisibles, ADR, plan des lots). À utiliser au lancement de tout nouveau projet, quand l'utilisateur donne une idée de projet à construire, ou quand un projet n'a pas encore d'ARCHITECTURE.md.
---

# Cadrage (phase 0)

But : connaître le projet de bout en bout avant de coder — ce qu'il fait, comment il est découpé, où il peut casser et comment on le répare. Aucune ligne de code applicatif pendant cette phase.

Référence : `<chemin-du-socle>/standards/01-cycle-de-vie.md`. Modèles : `<chemin-du-socle>/templates/projet/`.

## Étapes

1. **Comprendre ce qui existe** : lire ce que l'utilisateur a fourni (brief, fichiers, dépôt). Ne pas relire ce qui est déjà clair.
2. **Questions groupées, une seule fois** : rassembler toutes les inconnues qui changent l'architecture (utilisateurs, données sensibles, budget, hébergement imposé, échéance, intégrations externes, volume). Les poser en un seul questionnaire avec, pour chacune, une option recommandée. Ne pas demander ce qui a une réponse conventionnelle : choisir, et le noter comme hypothèse.
3. **Choisir le profil** le plus simple qui tient (tableau du standard 01). Toute complexité en plus doit être justifiée par un besoin.
4. **Rédiger**, à partir des modèles :
   - `ARCHITECTURE.md` : besoin, contraintes, schéma Mermaid, composants, dépendances externes (et comportement si elles tombent), environnements, exigences non fonctionnelles, menaces, plan des lots.
   - `docs/adr/0001-…` : un ADR par choix structurant (stack, hébergement, base, auth).
   - `RUNBOOK.md` : pour chaque composant et dépendance, la panne prévisible, sa détection, sa réparation, le rollback.
   - `AGENTS.md` + `CLAUDE.md` du projet (courts), `BLOQUANTS.md` vide.
5. **Plan des lots** : L0 = fondations (dépôt, CI, squelette). Ensuite des lots livrables et testables seuls, le plus risqué d'abord, avec pour chacun sa vérification.
6. **Pré-vol** : lister ce dont la construction aura besoin (accès, comptes, secrets à créer par l'humain, dépenses, pushes) — voir la skill `pre-vol`.
7. **Présenter pour validation** : un résumé court (le schéma, les choix et leurs raisons, les risques principaux, les lots), les hypothèses prises, puis demander la validation. C'est la porte de la phase 0.

## Fini quand

- Les fichiers ci-dessus existent et sont cohérents entre eux.
- Chaque dépendance externe a une ligne dans le runbook.
- Chaque lot a une vérification concrète.
- L'utilisateur a validé (ses réponses sont devenues des ADR).

## Pièges

- Sur-architecturer : pas de Kubernetes, microservices, Terraform ou file de messages sans besoin chiffré.
- Oublier l'exploitation : sauvegarde, rollback, alerte font partie du cadrage, pas de « plus tard ».
- Questions au compte-gouttes : tout regrouper en une fois.
