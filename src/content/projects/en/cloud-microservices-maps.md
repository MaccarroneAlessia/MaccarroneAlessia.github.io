---
title: "Cloud-Native Microservices on AWS"
summary: "Spring Boot microservices for traffic analysis, deployed on K3s and AWS with Terraform, Ansible and CI/CD."
course: "Cloud Systems, Distributed Systems Engineering"
tags: ["Java", "Spring Boot", "Kubernetes", "Terraform", "AWS", "Ansible", "CI/CD"]
repo: "https://github.com/MaccarroneAlessia/ServerApiMaps-Microservices"
report: "https://github.com/MaccarroneAlessia/ServerApiMaps-Microservices/blob/main/docs/report.md"
order: 6
---
Full development, containerization and Infrastructure as Code for a **Spring Boot** microservices application that analyzes traffic using Google Maps geocoding.

- **Resilience:** Resilience4j (circuit breaker, retry, time limiter); asynchronous processing with RabbitMQ.
- **Infrastructure on AWS with Terraform:** custom VPC, RDS MySQL in private subnets, Application Load Balancer, Parameter Store for secrets.
- **Orchestration:** K3s on EC2 nodes configured with Ansible; resource limits, liveness and readiness probes.
- **Security:** distroless JRE image running as a restricted user.
- **Automation:** CI/CD pipeline with GitHub Actions.
