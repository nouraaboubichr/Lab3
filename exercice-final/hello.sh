#!/usr/bin/env bash

function hello() {
  case "${1:-hello}" in
    hello) echo "Bonjour du Lab – version Hello" ;;
    goodbye) echo "Au revoir du Lab – version Goodbye" ;;
    *) echo "Usage : $0 [hello|goodbye]" >&2; return 1 ;;
  esac
}

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
  hello "$@"
fi
