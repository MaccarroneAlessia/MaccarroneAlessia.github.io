---
title: "Cloud-native microservices on AWS"
summary: "Spring Boot microservices for traffic analysis, deployed on K3s and AWS with Terraform, Ansible and CI/CD."
course: "Cloud Systems, Distributed Systems Engineering"
tags: ["Java", "Spring Boot", "Kubernetes", "Terraform", "AWS", "Ansible", "CI/CD"]
repo: "https://github.com/MaccarroneAlessia/ServerApiMaps-Microservices"
report: "https://github.com/MaccarroneAlessia/ServerApiMaps-Microservices/blob/main/docs/report.md"
order: 6
---
A Spring Boot microservices application that analyzes traffic with Google Maps geocoding. The work covers development, containerization and infrastructure as code.

- Resilience: Resilience4j adds a circuit breaker, retries and a time limiter. RabbitMQ handles asynchronous processing.
- AWS infrastructure with Terraform: a dedicated VPC, RDS MySQL in private subnets, an Application Load Balancer, and Parameter Store for secrets.
- Orchestration: K3s (lightweight Kubernetes) on EC2 nodes configured with Ansible, with resource limits and liveness and readiness probes.
- Security: a distroless JRE image that runs as a restricted user.
- Automation: a CI/CD pipeline with GitHub Actions.
