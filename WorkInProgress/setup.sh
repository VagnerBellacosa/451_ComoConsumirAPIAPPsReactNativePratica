#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")" && pwd)"
cd "$root/.."
[ ! -e legends-mobile ] || { echo 'Pasta legends-mobile já existe'; exit 1; }
npx create-expo-app@latest legends-mobile --template blank
cd legends-mobile
npx expo install @react-navigation/native @react-navigation/native-stack @react-navigation/bottom-tabs react-native-screens react-native-safe-area-context @react-native-async-storage/async-storage
cp "$root/App.js" "$root/README.md" .
cp -R "$root/src" "$root/tests" "$root/docs" "$root/.github" .
node --test tests/domain.test.cjs
