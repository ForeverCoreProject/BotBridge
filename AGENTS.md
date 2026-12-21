# AGENTS.md — BotBridge

The ForeverBots bot bridge (Python 3, standard library only) as its own repository and image. The cross-tree
agreements in `~/Developer/github.com/blairham/AGENTS.md` apply; this file adds what is specific to this repository.

- **Standard library only.** The image is `python:3.12-slim` with no `pip install`; keep it that way.
- The file protocol with the worldserver (the bridge folder, `Playerbot.Bridge.*`) is defined by ForeverBots'
  `BOT_BRIDGE.md`. A change to the protocol is a change to both repositories.
- `tini` is PID 1 in the image because python as PID 1 ignores SIGTERM; don't drop it.
- CI compiles the scripts, runs `--help`, and builds and starts the image. Push and read CI.
