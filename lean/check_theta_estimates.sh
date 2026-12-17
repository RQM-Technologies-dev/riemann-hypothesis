#!/bin/bash
# Run in a prepared Mathlib project. No builds or edits in the vendored proof.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
cd "${1:?Pass the path to a Mathlib project with its dependencies built}"
lake env lean --version
for module in ThetaIndexBound TwistedVolume; do
  file="$here/$module.lean"
  if grep -En '(^|[^[:alnum:]_])(sorry|admit|axiom)([^[:alnum:]_]|$)' "$file"; then
    echo "Unproved input in $module" >&2
    exit 1
  fi
  report="$(lake env lean "$file")" || { printf '%s\n' "$report" >&2; exit 1; }
  printf '%s\n' "$report"
  if [[ "$report" == *sorryAx* ]]; then exit 1; fi
  [[ "$(grep -c 'depends on axioms:' <<< "$report")" == "$(grep -c '^#print axioms' "$file")" ]]
done
