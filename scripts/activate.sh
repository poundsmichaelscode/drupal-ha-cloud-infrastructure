#!/usr/bin/env bash

PROJECT_ROOT="$(git rev-parse --show-toplevel)"

cd "$PROJECT_ROOT" || return 1

source "$PROJECT_ROOT/.venv/bin/activate"

export ANSIBLE_CONFIG="$PROJECT_ROOT/ansible/ansible.cfg"

if docker info >/dev/null 2>&1; then
    export TF_VAR_docker_host="$(docker context inspect \
      --format '{{.Endpoints.docker.Host}}')"
    echo "PASS: Docker is running"
else
    echo "WARNING: Start Docker Desktop"
fi

echo "PASS: Virtual environment activated"
echo "PASS: Ansible configuration loaded"

ansible --version
