#Vars Global

variable "aws_region" {
  description = "Região AWS para deploy"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nome do projeto (usado como prefixo)"
  type        = string
  default     = "togglemaster"
}

variable "environment" {
  description = "Ambiente (dev, staging, prod)"
  type        = string
  default     = "prod"
}

# Networking
variable "vpc_cidr" {
  description = "CIDR block da VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "AZs para deploy"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

variable "public_subnet_cidrs" {
  description = "CIDRs das subnets públicas"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "CIDRs das subnets privadas"
  type        = list(string)
  default     = ["10.0.10.0/24", "10.0.20.0/24"]
}

# EKS
variable "eks_cluster_version" {
  description = "Versão do Kubernetes no EKS"
  type        = string
  default     = "1.29"
}

variable "eks_node_instance_type" {
  description = "Tipo de instância dos worker nodes"
  type        = string
  default     = "t3.medium"
}

variable "eks_desired_nodes" {
  description = "Quantidade desejada de nodes"
  type        = number
  default     = 2
}

variable "eks_min_nodes" {
  description = "Mínimo de nodes"
  type        = number
  default     = 1
}

variable "eks_max_nodes" {
  description = "Máximo de nodes"
  type        = number
  default     = 4
}

# RDS
variable "db_instance_class" {
  description = "Classe da instância RDS"
  type        = string
  default     = "db.t3.micro"
}

variable "db_username" {
  description = "Username master do RDS"
  type        = string
  default     = "toggleadmin"
  sensitive   = true
}

variable "db_password" {
  description = "Senha master do RDS"
  type        = string
  sensitive   = true
}

# Redis
variable "redis_node_type" {
  description = "Tipo de nó do ElastiCache Redis"
  type        = string
  default     = "cache.t3.micro"
}

# Tags
variable "common_tags" {
  description = "Tags comuns a todos os recursos"
  type        = map(string)
  default = {
    Project     = "ToggleMaster"
    ManagedBy   = "Terraform"
    Environment = "prod"
  }
}
