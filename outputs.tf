# Outputs

#  Networking 
output "vpc_id" {
  description = "ID da VPC"
  value       = module.networking.vpc_id
}

#  EKS 
output "eks_cluster_name" {
  description = "Nome do cluster EKS"
  value       = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  description = "Endpoint do cluster EKS"
  value       = module.eks.cluster_endpoint
}

output "eks_kubeconfig_command" {
  description = "Comando para configurar kubectl"
  value       = "aws eks update-kubeconfig --name ${module.eks.cluster_name} --region ${var.aws_region}"
}

# RDS
output "rds_endpoints" {
  description = "Endpoints das instâncias RDS"
  value       = module.rds.db_endpoints
}

# ElastiCache
output "redis_endpoint" {
  description = "Endpoint do Redis"
  value       = module.elasticache.redis_endpoint
}

# DynamoDB
output "dynamodb_table_name" {
  description = "Nome da tabela DynamoDB"
  value       = module.dynamodb.table_name
}

# SQS
output "sqs_queue_url" {
  description = "URL da fila SQS"
  value       = module.sqs.queue_url
}

# ECR
output "ecr_repository_urls" {
  description = "URLs dos repositórios ECR"
  value       = module.ecr.repository_urls
}
