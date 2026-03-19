FROM node:22-slim

RUN apt-get update && apt-get install -y \
    git \
    curl \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

ENV PATH=/usr/local/bin:$PATH \
    PORT=18789 \
    OPENCLAW_HOME=/root/.openclaw

WORKDIR /app

RUN npm install -g openclaw@latest

# Create config safely (FIXED)
RUN mkdir -p /root/.openclaw && \
    cat <<EOC > /root/.openclaw/openclaw.json
{
  "agent": {
    "model": "qwen-plus"
  },
  "gateway": {
    "mode": "local"
  }
}
EOC

EXPOSE 18789

CMD ["sh", "-c", "openclaw gateway --port ${PORT} --allow-unconfigured"]
