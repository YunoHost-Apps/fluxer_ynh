### Initial setup

Get the setup token via SSH, then open <https://__DOMAIN__> to create the first admin account:

```bash
sudo -u __APP__ __INSTALL_DIR__/bin/fluxerd setup-token --config __INSTALL_DIR__/fluxer.env
```

### Configuration

- Admin panel: <https://__DOMAIN__/admin>
- Config file: `__INSTALL_DIR__/fluxer.env` (run `sudo systemctl reload __APP__` after editing)
- Data directory: `__DATA_DIR__`
