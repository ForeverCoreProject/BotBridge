# BotBridge

The bot bridge for [ForeverBots](https://github.com/ForeverCoreProject/ForeverBots): a program that lets a language
model talk and act for the bots. It reads the events the worldserver writes to its bridge folder
(`Playerbot.Bridge.*`), asks a model on an OpenAI-style API (Ollama at `http://127.0.0.1:11434/v1` by default) what a
bot says or does, and writes the answers back. Optional: the bots work without it.

How the server side works and how to configure it is in ForeverBots'
[BOT_BRIDGE.md](https://github.com/ForeverCoreProject/ForeverBots/blob/main/BOT_BRIDGE.md).

## Running it

```sh
python3 bot_bridge_ollama.py <the worldserver's BotBridge folder> --model llama3.2:3b
docker build -t bot-bridge . && docker run --rm -v <BotBridge folder>:/bridge bot-bridge /bridge --url http://<ollama>:11434/v1
```

`python3 bot_bridge_ollama.py --help` lists the options (`--url`, `--key`, `--workers`, `--keep-alive`, `--backup-*`, …).
Python 3, standard library only.

| File | What it is |
|---|---|
| `bot_bridge_ollama.py` | The bridge |
| `bot_bridge_example.py` | A minimal example bridge |
| `bot_bridge_eval.py`, `bot_bridge_eval_cases.jsonl` | Grades a model on fixed chat cases |
| `bot_bridge_models.txt`, `bot_bridge_api.txt`, `bot_bridge_backup.txt` | The launcher's model list and service templates |

## License and credits

GPL-2.0-or-later ([COPYING](COPYING)). By Karrz (Karrz1), as part of WoW Forever Bots; split out of
[Karrz1/ForeverCore](https://github.com/Karrz1/ForeverCore)'s `forever-bots` at 0.1.44, where its history is.
