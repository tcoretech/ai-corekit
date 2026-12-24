#!/bin/bash
# Create the network shared by the tunnel and public apps. It is external to
# Compose because AutoBuilder creates containers on it outside any project.
set -e
network="${APP_NETWORK:-public-apps}"
docker network inspect "$network" >/dev/null 2>&1 || docker network create "$network" >/dev/null
