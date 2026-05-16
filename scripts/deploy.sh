#!/usr/bin/env bash

# Скрипт завершит работу, если любая команда вернет ошибку (Bash Best Practices)
set -euo pipefail

echo "=== [1/4] Запуск Ansible: Закалка Linux и подготовка сети ==="
ansible-playbook -i ansible/inventory.ini ansible/site.yml

echo "=== [2/4] Добавление репозиториев Helm ==="
helm repo add bitnami https://charts.bitnami.com/bitnami
helm repo update

echo "=== [3/4] Деплой СУБД PostgreSQL ==="
helm upgrade --install postgres bitnami/postgresql \
  -f k8s-helm/postgres-values.yaml \
  --wait

echo "=== [4/4] Деплой Keycloak IAM ==="
helm upgrade --install keycloak bitnami/keycloak \
  -f k8s-helm/keycloak-values.yaml \
  --wait

echo "=== [5/5] Настройка Сетевого слоя (Nginx Ingress) ==="
kubectl apply -f k8s-helm/ingress.yaml

echo "=== Деплой успешно завершен! Стек Keycloak + Postgres + Nginx готов. ==="
