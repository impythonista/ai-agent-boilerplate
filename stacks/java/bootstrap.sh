#!/bin/bash
set -e
PROJECT_NAME=$1
echo "Select Java Framework: 1) Spring Boot (Maven)  2) Spring Boot (Gradle)  3) Quarkus  4) Skip"
read -p "Choice [1-4]: " FW
case $FW in
  1) curl -s https://spring.io -d type=maven-project -d javaVersion=21 -d name="$PROJECT_NAME" -d dependencies=web,validation -o starter.zip && unzip -q starter.zip && rm starter.zip ;;
  2) curl -s https://spring.io -d type=gradle-project -d javaVersion=21 -d name="$PROJECT_NAME" -d dependencies=web,validation -o starter.zip && unzip -q starter.zip && rm starter.zip ;;
  3) mvn io.quarkus.platform:quarkus-maven-plugin:create -DprojectGroupId=com.example -DprojectArtifactId="$PROJECT_NAME" ;;
  *) echo "Skipping Java scaffolding." ;;
esac
