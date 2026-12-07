#!/usr/bin/env bash
# Compile l'application puis exécute les tests autonomes (sans base MySQL).
set -euo pipefail
cd "$(dirname "$0")/.."
./scripts/build.sh
JAVAC="${JAVA_HOME:+$JAVA_HOME/bin/}javac"
JAVA="${JAVA_HOME:+$JAVA_HOME/bin/}java"
rm -rf build/test-classes
mkdir -p build/test-classes
find tests -name '*.java' > build/test-sources.txt
"$JAVAC" --release 17 -encoding UTF-8 -cp build/classes -d build/test-classes @build/test-sources.txt
"$JAVA" -cp "build/classes:build/test-classes" com.transport.security.PasswordHasherTest
