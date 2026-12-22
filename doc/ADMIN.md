### Accounts

Accounts are specific to the app; YunoHost accounts are not used. If no administrator can log in any more, this command prints a link to choose a new password (or an invitation link if the address has no account yet):

```bash
sudo -u __APP__ env CONTRIB_DATA_DIR=__DATA_DIR__ CONTRIB_BASE_URL=https://__DOMAIN__ \
    __INSTALL_DIR__/bin/invite_admin "First Last" address@example.org
```

### Git and GitHub

The app keeps its own clone of the data repository in `__DATA_DIR__/depot.git`, updated every 5 minutes. When a change is approved, it pushes a `contrib/…` branch to that repository, then opens the pull request if a GitHub repository is configured.

To change the repository, the branch or the GitHub repository, then apply:

```bash
yunohost app setting __APP__ git_remote -v https://github.com/owner/repository.git
yunohost app setting __APP__ git_branch -v main
yunohost app setting __APP__ github_repo -v owner/repository
yunohost app upgrade __APP__ --force
```

The bot token is in `__DATA_DIR__/github_token` (owner `__APP__`, mode 400). After creating or changing it, run `yunohost app upgrade __APP__ --force`.

### Checks

The checks run the tests of the data repository with Dart, offline. If they fail with "dart pub get --offline" after a change of the dependencies of the data repository, run `yunohost app upgrade __APP__ --force`: it fills the cache again.

### Logs

```bash
journalctl -u __APP__
```
