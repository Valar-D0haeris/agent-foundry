# <Nom du projet> — consignes pour agents

> Les règles générales du socle s'appliquent (AGENTS.md global). Ici : seulement ce qui est propre à ce projet.
> Garder ce fichier court : ce qu'un agent ne peut pas deviner en lisant le code.

## En une phrase

<Pour qui, pour quoi.> Phase actuelle : <0 cadrage | 1 fondations | 2 construction | 3 livraison>.

## Commandes

| Action | Commande |
|---|---|
| Installer | `<…>` |
| Lancer en local | `<…>` |
| Tests | `<…>` |
| Lint + format | `<…>` |
| Contrôle complet (comme la CI) | `<…>` |

## Carte

- Architecture : `ARCHITECTURE.md` · Pannes et rollback : `RUNBOOK.md` · Décisions : `docs/adr/` · En attente de l'humain : `BLOQUANTS.md`

## Conventions propres au projet

- <ex. : les montants sont en centimes (entiers), jamais en flottants>
- <ex. : toute route API passe par le validateur de schéma dans `app/schemas/`>

## Interdits (et quoi faire à la place)

- <ex. : ne pas appeler l'API de paiement réelle en test → utiliser le mode test et les clés de `.env.example`>

## Déploiement

<Où, comment, qui valide. Lien vers la section RUNBOOK.>
