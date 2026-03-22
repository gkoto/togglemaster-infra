# ToggleMaster - Infra (Terraform)

Repositório de IaC do ToggleMaster. Aqui fica todo o código Terraform que provisiona o ambiente na AWS.

## O que esse Terraform cria

O projeto tá dividido em módulos pra ficar mais organizado:

- **networking** — VPC com 2 subnets públicas, 2 privadas, Internet Gateway, NAT Gateway e route tables
- **eks** — Cluster EKS (v1.29) com node group em t3.medium e as IAM roles necessárias
- **rds** — 3 instâncias PostgreSQL 15 (uma pro auth, uma pro flag e uma pro targeting)
- **elasticache** — Cluster Redis 7.1 (usado pelo targeting e evaluation)
- **dynamodb** — Tabela ToggleMasterAnalytics (usada pelo analytics-service)
- **sqs** — Fila de eventos de avaliação + Dead Letter Queue
- **ecr** — 5 repositórios Docker, um pra cada microsserviço

## Backend remoto

O state do Terraform fica num bucket S3 com versionamento e criptografia, usando lock nativo (`use_lockfile = true`).

## Como rodar

```bash
terraform init      # inicializa e conecta no backend S3
terraform plan      # mostra o que vai ser criado/alterado
terraform apply     # cria os recursos na AWS (~15-20 min)
terraform output    # mostra endpoints, URLs, etc
terraform destroy   # remove tudo (rodar só depois de entregar!)
```

## Estrutura

```
.
├── main.tf              # provider, backend e chamada dos módulos
├── variables.tf         # variáveis do projeto
├── outputs.tf           # outputs (endpoints, URLs)
├── terraform.tfvars.example
└── modules/
    ├── networking/
    ├── eks/
    ├── rds/
    ├── elasticache/
    ├── dynamodb/
    ├── sqs/
    └── ecr/
```
