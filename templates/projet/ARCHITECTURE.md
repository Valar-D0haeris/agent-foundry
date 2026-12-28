# Architecture — <Nom du projet>

Dernière mise à jour : <AAAA-MM-JJ> · Profil : <site statique | app fullstack | API/service | monorepo | scripts>

## 1. Besoin

- Utilisateurs : <…>
- Ce que le système fait : <…>
- Hors périmètre : <…>
- Critères d'acceptation (vérifiables) : <…>

## 2. Contraintes

Budget : <…> · Hébergement : <…> · Données sensibles : <aucune | personnelles | financières | santé> · Échéance : <…>

## 3. Vue d'ensemble

```mermaid
flowchart LR
  U[Utilisateur] --> F[Front]
  F --> A[API]
  A --> D[(Base)]
  A --> X[Service externe]
```

| Composant | Rôle | Techno | Où il tourne | Données |
|---|---|---|---|---|
| <…> | <…> | <…> | <…> | <…> |

## 4. Dépendances externes

| Service | Pour quoi | Si indisponible | Secret nécessaire |
|---|---|---|---|
| <…> | <…> | <dégradation prévue> | <NOM_VARIABLE> |

## 5. Environnements

| Env | URL / hôte | Déployé par | Données |
|---|---|---|---|
| local | `localhost` | développeur | fictives |
| staging | <…> | CI sur `main` | fictives |
| prod | <…> | CI + validation humaine | réelles |

## 6. Exigences non fonctionnelles

Disponibilité (SLO) : <…> · Temps de réponse : <…> · Volume : <…> · Sauvegarde : RPO <…> / RTO <…>

## 7. Sécurité (menaces principales)

| Entrée / actif | Menace | Parade |
|---|---|---|
| <formulaire, webhook, secret…> | <…> | <…> |

## 8. Plan des lots

| Lot | Contenu | Dépend de | Risque | Vérification |
|---|---|---|---|---|
| L0 | Fondations (dépôt, CI, squelette) | — | faible | CI verte |
| L1 | <…> | L0 | <…> | <…> |
