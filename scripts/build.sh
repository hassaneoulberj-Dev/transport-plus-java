#!/usr/bin/env bash
# Compilation sous Linux/macOS (équivalent de build.ps1).
set -euo pipefail
cd "$(dirname "$0")/.."
JAVAC="${JAVA_HOME:+$JAVA_HOME/bin/}javac"
rm -rf build/classes
mkdir -p build/classes
find src -name '*.java' > build/sources.txt
"$JAVAC" --release 17 -encoding UTF-8 -d build/classes @build/sources.txt
# Copie des ressources (polices, images)
(cd src && find . -type f ! -name '*.java' -exec cp --parents {} ../build/classes/ \;)
echo "Compilation OK"
