#!/bin/bash
set -e
PROJECT_NAME=$1
echo "Select Rust Template: 1) Axum  2) Actix-web  3) CLI/Binary  4) Skip"
read -p "Choice [1-4]: " FW
case $FW in
  1) cargo init --name "$PROJECT_NAME" && cargo add axum tokio --features tokio/full && cargo add serde --features serde/derive && cargo add serde_json ;;
  2) cargo init --name "$PROJECT_NAME" && cargo add actix-web serde --features serde/derive ;;
  3) cargo init --name "$PROJECT_NAME" ;;
  *) echo "Skipping Rust scaffolding." ;;
esac
