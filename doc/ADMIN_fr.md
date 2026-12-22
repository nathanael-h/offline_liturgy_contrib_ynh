### Comptes

Les comptes sont propres à l'application ; les comptes YunoHost ne servent pas. Si plus aucun administrateur ne peut se connecter, cette commande affiche un lien pour choisir un nouveau mot de passe (ou un lien d'invitation si l'adresse n'a pas encore de compte) :

```bash
sudo -u __APP__ env CONTRIB_DATA_DIR=__DATA_DIR__ CONTRIB_BASE_URL=https://__DOMAIN__ \
    __INSTALL_DIR__/bin/invite_admin "Prénom Nom" adresse@exemple.org
```

### Git et GitHub

L'application tient son propre clone du dépôt de données dans `__DATA_DIR__/depot.git`, mis à jour toutes les 5 minutes. À l'approbation d'une modification, elle pousse une branche `contrib/…` vers ce dépôt, puis ouvre la pull request si un dépôt GitHub est configuré.

Pour changer de dépôt, de branche ou de dépôt GitHub, puis appliquer :

```bash
yunohost app setting __APP__ git_remote -v https://github.com/proprietaire/depot.git
yunohost app setting __APP__ git_branch -v main
yunohost app setting __APP__ github_repo -v proprietaire/depot
yunohost app upgrade __APP__ --force
```

Le jeton du bot est dans `__DATA_DIR__/github_token` (propriétaire `__APP__`, mode 400). Après l'avoir créé ou changé, lancez `yunohost app upgrade __APP__ --force`.

### Vérifications

Les vérifications lancent les tests du dépôt de données avec Dart, hors ligne. Si elles échouent sur « dart pub get --offline » après un changement des dépendances du dépôt de données, lancez `yunohost app upgrade __APP__ --force` : il remplit de nouveau le cache.

### Journaux

```bash
journalctl -u __APP__
```
