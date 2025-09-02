#!/bin/bash
set -e
export REG_TOKEN=
export GITLAB_URL=https://gitlab.com/
export TAGS=local
export DESC=runner-local

# Instalação do GitLab Runner
if ! command -v gitlab-runner &> /dev/null; then
  echo "Instalando GitLab Runner..."
  curl -L "https://packages.gitlab.com/install/repositories/runner/gitlab-runner/script.deb.sh" | sudo bash
  sudo apt install gitlab-runner
else
  echo "GitLab Runner já está instalado."
fi

echo "Deseja registrar o runner agora? (s/n)"
read -r REG
if [[ "$REG" == "s" ]]; then  
  sudo gitlab-runner register \
    --non-interactive \
    --url "$GITLAB_URL" \
    --registration-token "$REG_TOKEN" \
    --description "$DESC" \
    --tag-list "$TAGS" \
    --executor "docker" \
    --docker-image alpine:latest
else
  echo "Registro do runner pulado."
fi

echo "Script finalizado."
