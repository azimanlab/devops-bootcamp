#!/bin/bash
set -euxo pipefail

# Install Docker Engine and the Docker Compose plugin.
curl -fsSL https://get.docker.com | sh
systemctl enable --now docker

# SSM sessions log in as ssm-user; let that user run docker without sudo.
id ssm-user &>/dev/null || useradd -m ssm-user
usermod -aG docker ssm-user

# Rackula persistent stack.
# Web UI: host port 8080. API: internal Docker network only, port 3001.
mkdir -p /opt/rackula/data
cd /opt/rackula
curl -fsSL https://raw.githubusercontent.com/RackulaLives/Rackula/main/deploy/docker-compose.persist.yml -o docker-compose.yml
chown 1001:1001 /opt/rackula/data
docker compose up -d
