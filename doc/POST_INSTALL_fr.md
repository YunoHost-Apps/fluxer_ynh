Pour créer le premier compte administrateur, récupérez le jeton d'installation via SSH :

```bash
sudo -u __APP__ __INSTALL_DIR__/bin/fluxerd setup-token --config __INSTALL_DIR__/fluxer.env
```

Ouvrez ensuite <https://__DOMAIN__> et suivez l'assistant.

Pour les appels vocaux et vidéo derrière un routeur, redirigez les ports TCP `__PORT_LIVEKIT_TCP__` et UDP `__PORT_LIVEKIT_UDP__`.
