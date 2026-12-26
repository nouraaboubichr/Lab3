#!/usr/bin/env bash

function greet() {
  echo "Bonjour depuis feature A et B!"
}

# Appeler la fonction uniquement si le script est exécuté directement.
if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  greet
fi
