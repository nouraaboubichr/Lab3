#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
source ./greetA.sh
resultat="$(greet)"
[[ "$resultat" == "Bonjour depuis feature A et B!" ]] || exit 1
printf '%s\n' "$resultat"
echo "TEST OK"
