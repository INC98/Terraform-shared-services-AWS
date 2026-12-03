output "queue_url" {
  # nombre de la queue creada en el main.tf
  value = aws_sqs_queue.this.url
}