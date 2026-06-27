module "lambda" {
  source = "./modules/lambda"

  lambda_name = var.lambda_name
  lambda_zip  = var.lambda_zip
  handler     = var.handler
  runtime     = var.runtime
}

terraform {
  backend "s3" {
    bucket         = "terraform-gha-state-rohit"
    key            = "lamnbda/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-gha-locks"
    encrypt        = true
  }
}
