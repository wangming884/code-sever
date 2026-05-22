FROM ghcr.io/coder/code-server:latest

USER root

RUN apt-get update && apt-get install -y \
    git \
    curl \
    wget \
    unzip \
    nano \
    && rm -rf /var/lib/apt/lists/*

USER coder

WORKDIR /home/coder/project

CMD ["sh", "-c", "code-server --bind-addr 0.0.0.0:${PORT:-10000} --auth password /home/coder/project"]