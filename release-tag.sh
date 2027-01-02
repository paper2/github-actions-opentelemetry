#!/usr/bin/env bash
set -euo pipefail
git config user.name "github-actions[bot]"
git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
target=ac4c004f5c4e51ebef1425b6c2ae1af832b79a12
git fetch origin main
git tag -a v1.0.2 "$target" -m "v1.0.2"
git tag -fa v1 "$target" -m "v1"
git push origin v1.0.2
git push --force origin v1
git push origin --delete release-tag-v1.0.2 || true
