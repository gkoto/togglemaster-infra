output "repository_urls" {
  description = "Map de service -> URL do repositório ECR"
  value = {
    for name, repo in aws_ecr_repository.services :
    name => repo.repository_url
  }
}

output "registry_id" {
  value = values(aws_ecr_repository.services)[0].registry_id
}
