# The Fintech Core Infrastructure

Инфраструктурный пет-проект, моделирующий Production-ready окружение для финтех-сервисов с упором на безопасность, оркестрацию и автоматизацию.

## Используемый стек технологий:
* **ОС и Сети:** Linux (Ubuntu LTS), UFW Firewall, sysctl оптимизация, Nginx Ingress.
* **IaC (Инфраструктура как код):** Terraform, Ansible (модульная структура ролей).
* **Оркестрация:** Kubernetes, Helm v3.
* **Приложения:** Keycloak (IAM), PostgreSQL.
* **CI/CD:** GitLab CI (Пайплайн с валидацией, стадиями сборки и ручным аппрувом деплоя).

## Архитектура проекта:
1. **Terraform** разворачивает сеть и виртуальную ноду.
2. **Ansible** производит "закалку" (hardening) Linux, настраивает параметры ядра для сети K8s и ставит `containerd`.
3. **Bash/Helm** разворачивают отказоустойчивый стек Keycloak + Postgres.
4. **Nginx Ingress** закрывает контур, обеспечивая SSL-редирект и защиту от DDoS через Rate Limiting.
