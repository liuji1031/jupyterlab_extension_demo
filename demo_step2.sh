#!/bin/bash

# restart provision api
cd gitlab_setup
docker compose down provision-api

export GITLAB_ADMIN_TOKEN=<token>
docker compose up -d provision-api