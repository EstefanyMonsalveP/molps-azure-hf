#!/usr/bin/env bash
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"

az ml environment create --file env/eval.yml \
  --resource-group rg-mlopsrafael \
  --workspace-name mlw-mlopsrafael

az ml environment show --name sentiment-eval --version 3 \
  --resource-group rg-mlopsrafael \
  --workspace-name mlw-mlopsrafael \
  --output table
