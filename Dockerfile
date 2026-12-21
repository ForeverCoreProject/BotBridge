# The bot bridge as an image of its own: reads the worldserver's bridge folder and asks a language model on an
# OpenAI-style API (Ollama by default) to talk and act for the bots. Standard library only, so no pip install.
FROM python:3.12-slim
# tini as PID 1: python as PID 1 ignores SIGTERM, and every stop waited out the grace period
RUN apt-get update && apt-get install -y --no-install-recommends tini && rm -rf /var/lib/apt/lists/*
COPY bot_bridge_ollama.py /app/bot_bridge_ollama.py
ENV PYTHONUNBUFFERED=1
ENTRYPOINT ["/usr/bin/tini", "-g", "--", "python", "/app/bot_bridge_ollama.py"]
