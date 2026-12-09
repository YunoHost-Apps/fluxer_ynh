### Configuration initiale

Récupérez le jeton d'installation via SSH, puis ouvrez <https://__DOMAIN__> pour créer le premier compte administrateur :

```bash
sudo -u __APP__ __INSTALL_DIR__/bin/fluxerd setup-token --config __INSTALL_DIR__/fluxer.env
```

### Configuration

- Panneau d'administration : <https://__DOMAIN__/admin>
- Fichier de configuration : `__INSTALL_DIR__/fluxer.env` (lancez `sudo systemctl reload __APP__` après modification)
- Répertoire de données : `__DATA_DIR__`
