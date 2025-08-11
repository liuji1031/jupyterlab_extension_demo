#!/bin/bash

# 1. GitLab Setup

# Clone or download the repository
git clone https://github.com/liuji1031/gitlab_setup.git
cd gitlab_setup

# Create development environment file (see ENV_CONFIGURATION.md)
# uses .env.dev template, modify as needed

# Quick development setup (runs on localhost:8443 with SSL)
./configure.sh --dev
./setup.sh
./start.sh

# (Accept self-signed certificate warning in browser)
# the server should be available at https://localhost:8443
# admin user: root
# admin password: development123

# print the nginx gateway IP
echo "NGINX GATEWAY IP:"
docker inspect -f '{{range .NetworkSettings.Networks}}{{.Gateway}}{{end}}' gitlab-nginx

echo "Fill in the nginx gateway IP in the jupyter_notebook/docker-compose.yml file at line 15 and 19"
