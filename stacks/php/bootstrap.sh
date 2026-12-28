#!/bin/bash
set -e
echo "Select PHP Framework: 1) Laravel  2) Symfony  3) CodeIgniter 4  4) WordPress  5) Skip"
read -p "Choice [1-5]: " FW
case $FW in
  1) composer create-project laravel/laravel tmp_app && shopt -s dotglob && mv tmp_app/* . && rm -rf tmp_app ;;
  2) composer create-project symfony/skeleton tmp_app && shopt -s dotglob && mv tmp_app/* . && rm -rf tmp_app ;;
  3) composer create-project codeigniter4/appstarter tmp_app && shopt -s dotglob && mv tmp_app/* . && rm -rf tmp_app ;;
  4) wp core download || echo "Install wp-cli to auto-download WordPress." ;;
  *) echo "Skipping PHP scaffolding." ;;
esac
