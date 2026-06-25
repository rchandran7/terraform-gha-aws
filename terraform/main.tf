module "lambda" {
  source = "./modules/lambda"

  lambda_name = var.lambda_name
  lambda_zip  = var.lambda_zip
  handler     = var.handler
  runtime     = var.runtime
}