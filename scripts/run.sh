#!/usr/bin/env bash
# Compilation puis lancement sous Linux/macOS (équivalent de run.ps1).
set -euo pipefail
cd "$(dirname "$0")/.."
./scripts/build.sh
JAVA="${JAVA_HOME:+$JAVA_HOME/bin/}java"
exec "$JAVA" -cp "build/classes:lib/*" com.transport.main
