# IAM Integration on Kubernetes (Zero Trust Platform)

## Overview

IAM Okta integration on Kubernetes code implementing zero trust,
highly secure, scalable enterprise platform code using:

- Istio Gateway
- mTLS
- AuthorizationPolicy (RBAC)
- Kafka secured messaging

## Architecture

User → Istio Gateway → JWT (Okta) → RBAC → Service → Kafka

## Features

- Zero Trust security
- Identity-based access
- End-to-end encryption (mTLS)
- Kafka ACL + TLS
- Terraform infra provisioning
- CI/CD via GitHub Actions

## Deploy

```bash
bash scripts/deploy-all.sh

```

![Arc Diagram](images/IAM-Arc-Diagram.png "IAM architecture")
