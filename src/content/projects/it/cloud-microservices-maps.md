---
title: "Microservizi cloud-native su AWS"
summary: "Microservizi Spring Boot per analisi del traffico, su K3s e AWS con Terraform, Ansible e CI/CD."
course: "Cloud Systems, Distributed Systems Engineering"
tags: ["Java", "Spring Boot", "Kubernetes", "Terraform", "AWS", "Ansible", "CI/CD"]
repo: "https://github.com/MaccarroneAlessia/ServerApiMaps-Microservices"
report: "https://github.com/MaccarroneAlessia/ServerApiMaps-Microservices/blob/main/docs/report.md"
order: 6
---
Sviluppo, containerizzazione e Infrastructure as Code di un'applicazione a microservizi **Spring Boot** per l'analisi del traffico con geocoding tramite Google Maps.

- **Resilienza:** Resilience4j (circuit breaker, retry, time limiter); elaborazione asincrona con RabbitMQ.
- **Infrastruttura su AWS con Terraform:** VPC dedicata, RDS MySQL in subnet private, Application Load Balancer, Parameter Store per i segreti.
- **Orchestrazione:** K3s su nodi EC2 configurati con Ansible; limiti di risorse, liveness e readiness probe.
- **Sicurezza:** immagine con JRE distroless eseguita da utente con privilegi ridotti.
- **Automazione:** pipeline CI/CD con GitHub Actions.
