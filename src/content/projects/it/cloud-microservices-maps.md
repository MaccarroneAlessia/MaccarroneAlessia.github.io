---
title: "Microservizi cloud-native su AWS"
summary: "Microservizi Spring Boot che analizzano il traffico, distribuiti su K3s e AWS con Terraform, Ansible e CI/CD."
course: "Cloud Systems, Distributed Systems Engineering"
tags: ["Java", "Spring Boot", "Kubernetes", "Terraform", "AWS", "Ansible", "CI/CD"]
repo: "https://github.com/MaccarroneAlessia/ServerApiMaps-Microservices"
report: "https://github.com/MaccarroneAlessia/ServerApiMaps-Microservices/blob/main/docs/report.md"
order: 6
---
Sviluppo, containerizzazione e infrastruttura come codice (Infrastructure as Code) di un'applicazione a microservizi Spring Boot per l'analisi del traffico, con geocoding tramite Google Maps.

- Resilienza: con Resilience4j sono stati aggiunti circuit breaker, retry e time limiter; RabbitMQ gestisce l'elaborazione asincrona (async).
- Infrastruttura su AWS con Terraform: una VPC dedicata, un database RDS MySQL in subnet private, un Application Load Balancer e Parameter Store per i segreti di configurazione.
- Orchestrazione: K3s (una versione leggera di Kubernetes) su nodi EC2 configurati con Ansible, con limiti di risorse e controlli liveness e readiness.
- Sicurezza: immagine JRE distroless, cioè senza strumenti di sistema, eseguita con un utente a privilegi ridotti.
- Automazione: pipeline CI/CD con GitHub Actions.
