output "db_endpoints" {
  description = "Map de service -> endpoint do RDS"
  value = {
    for i, svc in ["auth", "flag", "targeting"] :
    svc => aws_db_instance.postgres[i].endpoint
  }
}

output "db_security_group_id" {
  value = aws_security_group.rds.id
}
