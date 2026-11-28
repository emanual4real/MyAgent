#!/bin/sh
set -eu

base_model=$(awk '$1 == "FROM" { print $2; exit }' /Modelfile)
if [ -z "$base_model" ]; then
  echo "Modelfile must specify a base model with FROM." >&2
  exit 1
fi

ollama pull "$base_model"
ollama create local-coder -f /Modelfile
