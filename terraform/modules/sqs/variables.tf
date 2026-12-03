variable "queue_name" {
  description = "The name of the SQS queue"
  type = string
}

variable "tags" {
  type = map(string)
}