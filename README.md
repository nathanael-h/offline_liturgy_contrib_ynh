# Liturgy Contrib for YunoHost

YunoHost package of [offline-liturgy-contrib](https://github.com/franzoom/offline-liturgy-contrib): propose changes to the [offline-liturgy](https://github.com/franzoom/offline-liturgy) data through forms, with review and pull requests.

See [doc/DESCRIPTION.md](doc/DESCRIPTION.md) and [doc/ADMIN.md](doc/ADMIN.md).

## Install

The app needs a full domain (or subdomain).

```bash
sudo yunohost app install https://github.com/nathanael-h/offline_liturgy_contrib_ynh
```

The install builds the app with the Dart SDK, which takes a few minutes. The checks use up to about 800 MB of RAM.
