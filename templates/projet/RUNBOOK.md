# Runbook — <Nom du projet>

Quand quelque chose casse : trouver le symptôme ci-dessous, suivre les étapes, puis écrire un post-mortem si c'était en prod.

## Vérifier l'état

- Santé : `<commande ou URL /health>`
- Journaux : `<commande>`
- Dernière version déployée : `<commande>`

## Pannes connues

### <Nom de la panne, ex. « la base ne répond plus »>

- **Symptôme** : <ce qu'on voit>
- **Détection** : <alerte, healthcheck, log>
- **Cause probable** : <…>
- **Réparer** : <étapes, commandes>
- **Vérifier** : <comment on sait que c'est réparé>

## Déployer

`<commande / workflow>` puis smoke test `<commande>`.

## Revenir en arrière (rollback)

1. `<redéployer la version précédente : commande>`
2. `<migration de base : compatible ? procédure>`
3. Smoke test.

Dernier essai de rollback : <AAAA-MM-JJ>.

## Sauvegarde et restauration

Sauvegarde : `<où, quand>` · Restauration : `<commande>` · Dernier test de restauration : <AAAA-MM-JJ>.

## Contacts et accès

<Qui a accès à quoi (sans aucun secret).>
