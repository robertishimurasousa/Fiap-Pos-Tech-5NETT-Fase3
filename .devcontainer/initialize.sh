#!/bin/sh
set -eu
cd "$(dirname "$0")/.."

# O Docker precisa do arquivo antes de criar o container.
if [ ! -f .env ]; then
    umask 077
    set -C
    chave=$(openssl rand -hex 32)
    codigo=$(openssl rand -hex 32)
    printf 'ESCOLA_JWT_CHAVE=%s\nESCOLA_JWT_CODIGO=%s\n' "$chave" "$codigo" > .env
fi
