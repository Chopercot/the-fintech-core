# The Fintech Core Infrastructure

A production-ready infrastructure pet project modeling a secure, scalable, and automated environment for financial technology services. The project focuses on infrastructure-as-code (IaC), container orchestration, operating system hardening, and robust CI/CD pipelines.

## Tech Stack Overview
* **OS & Networking:** Linux (Ubuntu LTS), UFW Firewall, Linux Kernel Tuning (`sysctl`), Nginx Ingress Controller.
* **Infrastructure as Code (IaC):** Terraform, Ansible (Modular Role Architecture).
* **Orchestration & Containers:** Kubernetes (built with `kubeadm`), Helm v3, `containerd` runtime.
* **Applications & Database:** Keycloak (IAM), PostgreSQL.
* **CI/CD:** GitLab CI/CD (Multi-stage validation and automated deployment).

## Infrastructure Architecture

1. **Provisioning Layer (Terraform):** Automatically provisions isolated cloud networks, subnets, and compute instances within the cloud environment.
2. **Configuration & Hardening Layer (Ansible):** Automatically configures newly created Linux nodes. Applies OS hardening policies, fine-tunes network kernels for high-load container traffic via `sysctl`, sets up firewall zones using `UFW`, and deploys the modern `containerd` container runtime.
3. **Application & Storage Layer (Helm):** Deploys an enterprise-grade Identity and Access Management system (**Keycloak**) running in High Availability mode (2 replicas) connected to a persistent **PostgreSQL** database node with safe volume mounts.
4. **Ingress & Security Layer (Nginx Ingress):** Manages external traffic routing, enforces global HTTP-to-HTTPS redirection, and applies enterprise security policies including request body size limits and DDoS protection via **Rate Limiting (RPS/RPM)**.
5. **Automation Layer (GitLab CI & Bash):** Implements a declarative pipeline enforcing strict code quality checks (`terraform validate`, `ansible-lint`), continuous infrastructure delivery, and automated software deployment with controlled manual triggers (`when: manual`) for production releases.
