To create the first admin account, get the setup token via SSH:

```bash
sudo -u __APP__ __INSTALL_DIR__/bin/fluxerd setup-token --config __INSTALL_DIR__/fluxer.env
```

Then open <https://__DOMAIN__> and follow the setup wizard.

For voice and video calls behind a router, forward TCP `__PORT_LIVEKIT_TCP__` and UDP `__PORT_LIVEKIT_UDP__`.
