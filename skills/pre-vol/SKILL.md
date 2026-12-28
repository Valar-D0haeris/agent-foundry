---
name: pre-vol
description: Autorisations groupées avant une session de travail longue ou sans surveillance — recenser d'un coup tout ce qui pourrait interrompre le travail (accès, permissions, pushes, fusions, migrations, production, dépenses, décisions), le faire valider en une seule fois, puis travailler sans interruption en contournant les points refusés. À utiliser avant tout travail de plus de ~30 minutes, avant un lot de construction, ou quand l'utilisateur dit de mener une tâche jusqu'au bout.
---

# Pré-vol

Référence : `<chemin-du-socle>/standards/06-agents-et-autorisations.md`.

## Étapes

1. **Lire le plan du travail** (lots, tâches) et, pour chaque étape, se demander : qu'est-ce qui pourrait m'arrêter ?
   - accès : serveur, VPN/Tailscale, comptes, clés, CLI authentifiées (`gh auth status`, etc.) — vérifier ce qui se vérifie sans rien changer ;
   - commandes qui demanderont une permission (installation, Docker, réseau) ;
   - Git distant : push, création de PR, fusion, création de dépôt ;
   - données : migrations, suppressions ;
   - production : déploiement, DNS, publication ;
   - argent : achats, abonnements, API payantes ;
   - décisions qui reviennent à l'humain (produit, design, priorités).
2. **Présenter la liste en une seule fois**, une case par point, avec pour chacun ce qui est fait si c'est refusé (questionnaire à choix multiples si l'outil le permet, sinon liste numérotée).
3. **Traduire les accords** :
   - permissions durables → proposer le profil `lecture` / `dev` / `infra` adapté (`templates/projet/.claude/settings.*.json`). C'est l'humain qui le pose ; l'agent ne modifie jamais ses propres permissions ;
   - secrets à créer → l'humain les saisit lui-même (terminal, coffre, interface du service), jamais dans le chat.
4. **Écrire les refus et les points humains** dans `BLOQUANTS.md`, avec ce qui en dépend.
5. **Réordonner le plan** : d'abord tout ce qui ne dépend d'aucun bloquant.
6. **Travailler sans interrompre.** Un nouveau blocage imprévu → `BLOQUANTS.md`, tâche suivante indépendante. Ne s'arrêter que pour une action irréversible non couverte.
7. **À la fin** : rapport court — fait, vérifié, en attente (renvoi vers `BLOQUANTS.md`), et comment reprendre.

## Ce que l'agent ne fait jamais, même avec accord

Approuver une demande de permission à la place de l'humain, saisir un mot de passe ou une clé, élargir ses propres permissions, payer.
