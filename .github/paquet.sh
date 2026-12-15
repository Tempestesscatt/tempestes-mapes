#!/usr/bin/env bash
#   paquet.sh tancar <carpeta> <fitxer.enc>
#   paquet.sh obrir  <fitxer.enc> <carpeta>
set -euo pipefail
: "${ARTIFACT_KEY:?Falta el secret ARTIFACT_KEY}"
case "$1" in
  tancar) tar -C "$2" -cf - . | openssl enc -aes-256-cbc -pbkdf2 -iter 200000 -salt -pass env:ARTIFACT_KEY -out "$3" ;;
  obrir)  mkdir -p "$3"; openssl enc -d -aes-256-cbc -pbkdf2 -iter 200000 -pass env:ARTIFACT_KEY -in "$2" | tar -C "$3" -xf - ;;
  *) echo "Ús: paquet.sh tancar|obrir ..."; exit 1 ;;
esac
