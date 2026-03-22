#SQS 

resource "aws_sqs_queue" "evaluation_events_dlq" {
  name                      = "${var.project_name}-${var.environment}-evaluation-events-dlq"
  message_retention_seconds = 1209600  # 14 dias

  tags = {
    Name = "${var.project_name}-${var.environment}-evaluation-events-dlq"
  }
}

resource "aws_sqs_queue" "evaluation_events" {
  name                       = "${var.project_name}-${var.environment}-evaluation-events"
  delay_seconds              = 0
  max_message_size           = 262144
  message_retention_seconds  = 345600  # 4 dias
  receive_wait_time_seconds  = 10      # Long polling
  visibility_timeout_seconds = 60

  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.evaluation_events_dlq.arn
    maxReceiveCount     = 3
  })

  tags = {
    Name = "${var.project_name}-${var.environment}-evaluation-events"
  }
}
