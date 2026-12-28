#!/bin/bash
set -e
echo "Select Ruby Framework: 1) Rails (Full)  2) Rails (API)  3) Sinatra  4) Skip"
read -p "Choice [1-4]: " FW
case $FW in
  1) rails new . --force --skip-git ;;
  2) rails new . --api --force --skip-git ;;
  3) bundle init && bundle add sinatra puma rspec rubocop && printf "require 'sinatra'\nget('/health') { { status: 'ok' }.to_json }\n" > app.rb ;;
  *) echo "Skipping Ruby scaffolding." ;;
esac
