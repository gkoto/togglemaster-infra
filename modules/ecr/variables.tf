variable "project_name" { type = string }

variable "services" {
  description = "Lista de microsserviços para criar repositórios ECR"
  type        = list(string)
}
