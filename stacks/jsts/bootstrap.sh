#!/bin/bash
set -e
echo "Select JS/TS Framework: 1) Next.js  2) React+Vite  3) NestJS  4) Express+TS  5) Skip"
read -p "Choice [1-5]: " FW
case $FW in
  1) npx create-next-app@latest tmp_app --ts --tailwind --eslint --app --src-dir --import-alias "@/*" --yes && shopt -s dotglob && mv tmp_app/* . && rm -rf tmp_app ;;
  2) npm create vite@latest tmp_app -- --template react-ts && shopt -s dotglob && mv tmp_app/* . && rm -rf tmp_app && npm install ;;
  3) npx @nestjs/cli new tmp_app --package-manager npm --skip-git && shopt -s dotglob && mv tmp_app/* . && rm -rf tmp_app ;;
  4) npm init -y && npm install express dotenv && npm install -D typescript @types/node @types/express tsx && npx tsc --init --rootDir src --outDir dist --strict true && mkdir -p src && printf "import express from 'express';\nconst app = express();\napp.get('/health', (_req, res) => res.json({ status: 'ok' }));\napp.listen(3000);\n" > src/index.ts ;;
  *) echo "Skipping JS/TS scaffolding." ;;
esac
