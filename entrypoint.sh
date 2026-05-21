#!/bin/bash
HOST_UID="${HOST_UID:-1000}"
HOST_GID="${HOST_GID:-1000}"

if [ "$(id -g node)" != "$HOST_GID" ]; then
    groupmod -g "$HOST_GID" node 2>/dev/null || true
fi
if [ "$(id -u node)" != "$HOST_UID" ]; then
    usermod -u "$HOST_UID" node 2>/dev/null || true
fi

chown -R node:node /home/node /workspace 2>/dev/null || true

exec gosu node "$@"