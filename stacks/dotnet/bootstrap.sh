#!/bin/bash
set -e
PROJECT_NAME=$1
echo "Select .NET Template: 1) Web API (Controllers)  2) Minimal API  3) Blazor  4) MVC  5) Skip"
read -p "Choice [1-5]: " FW
case $FW in
  1) dotnet new webapi --use-controllers -n "$PROJECT_NAME" -o . --force ;;
  2) dotnet new webapi -n "$PROJECT_NAME" -o . --force ;;
  3) dotnet new blazor -n "$PROJECT_NAME" -o . --force ;;
  4) dotnet new mvc -n "$PROJECT_NAME" -o . --force ;;
  *) echo "Skipping .NET scaffolding." ;;
esac
