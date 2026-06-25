variable "aws_region" {
  default = "us-east-1"
}

variable "lambda_name" {
  description = "Lambda name"
  type        = string
}

variable "lambda_zip" {
  description = "Path to lambda zip"
  type        = string
}

variable "handler" {
  default = "lambda.handler"
}

variable "runtime" {
  default = "python3.11"
}