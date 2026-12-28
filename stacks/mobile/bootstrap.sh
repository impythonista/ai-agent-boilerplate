#!/bin/bash
set -e
PROJECT_NAME=${1//-/_}
echo "Select Mobile Framework: 1) Flutter  2) React Native (Expo TS)  3) React Native CLI (TS)  4) Skip"
read -p "Choice [1-4]: " FW
case $FW in
  1) flutter create --project-name "$PROJECT_NAME" . ;;
  2) npx create-expo-app@latest tmp_app --template blank-typescript --yes && shopt -s dotglob && mv tmp_app/* . && rm -rf tmp_app ;;
  3) npx @react-native-community/cli@latest init "$PROJECT_NAME" --directory . --skip-git ;;
  *) echo "Skipping Mobile scaffolding." ;;
esac
