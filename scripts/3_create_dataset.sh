#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"

az ml data create --file data/definition.yml \
  --resource-group rg-mlopsrafael \
  --workspace-name mlw-mlopsrafael

az ml data show --name comentarios-eval --version 1 \
  --resource-group rg-mlopsrafael \
  --workspace-name mlw-mlopsrafael \
  --output table
