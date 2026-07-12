#!/bin/bash
set -e
cd "$(dirname "$0")"
git push -u origin main
gh api --method POST repos/bt-heidi/dvt-vein-scrnaseq-explorer/pages \
  -f 'source[branch]=main' -f 'source[path]=/' || \
  echo "Pages may already be enabled, or enable it in Settings -> Pages."
echo "Live shortly at: https://bt-heidi.github.io/dvt-vein-scrnaseq-explorer/"
