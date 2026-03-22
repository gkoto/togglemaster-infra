output "queue_url" {
  value = aws_sqs_queue.evaluation_events.url
}

output "queue_arn" {
  value = aws_sqs_queue.evaluation_events.arn
}

output "dlq_url" {
  value = aws_sqs_queue.evaluation_events_dlq.url
}
