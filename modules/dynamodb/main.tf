
# DynamoDB - Tabela ToggleMasterAnalytics


resource "aws_dynamodb_table" "analytics" {
  name         = "ToggleMasterAnalytics"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "flag_name"
  range_key    = "timestamp"

  attribute {
    name = "flag_name"
    type = "S"
  }

  attribute {
    name = "timestamp"
    type = "S"
  }

  tags = {
    Name        = "ToggleMasterAnalytics"
    Project     = var.project_name
    Environment = var.environment
  }
}
