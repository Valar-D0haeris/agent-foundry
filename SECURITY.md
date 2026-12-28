# Politique de sécurité

Ce dépôt ne contient que de la documentation, des modèles et un script d'installation : aucun secret, aucune clé, aucun identifiant n'y a sa place. Les fichiers `.env.example` ne contiennent que des valeurs factices.

## Signaler un problème

Si vous trouvez un secret exposé, une instruction dangereuse dans un modèle, ou un comportement risqué du script `install/install.ps1`, signalez-le **en privé** :

- par e-mail : **portfolio@digitaladams.eu**
- ou via le signalement privé de vulnérabilité de GitHub, si activé sur le dépôt.

Merci de ne pas ouvrir d'issue publique pour un secret exposé, et de ne jamais joindre à votre message une clé, un token, un lien de connexion ou un fichier `.env` réel — décrivez le problème, pas la valeur.

## Bonnes pratiques attendues des utilisateurs du socle

- Ne jamais committer de secret : un secret commité est considéré comme fuité, il faut le révoquer puis nettoyer l'historique.
- Lancer `install/install.ps1 -Check` avant toute installation pour voir exactement ce qui changerait sur le poste.
- Adapter les profils de permissions de `templates/projet/.claude/` à votre projet avant de les utiliser.
