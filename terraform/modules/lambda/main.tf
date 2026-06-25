resource "aws_iam_role" "lambda_role" {
  name = "${var.lambda_name}-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Action = "sts:AssumeRole",
      Effect = "Allow",
      Principal = {
        Service = "lambda.amazonaws.com"
      }
    }]
  })
}

resource "time_sleep" "wait_for_iam" {
  depends_on = [aws_iam_role.lambda_role]

  create_duration = "30s"
}

resource "aws_lambda_function" "this" {
  function_name = var.lambda_name
  role          = aws_iam_role.lambda_role.arn
  handler       = var.handler
  runtime       = var.runtime

  filename         = var.lambda_zip
  source_code_hash = filebase64sha256(var.lambda_zip)

  depends_on = [time_sleep.wait_for_iam]
}
