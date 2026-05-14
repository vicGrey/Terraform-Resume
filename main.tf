terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  required_version = ">= 1.2"
  backend "s3" {
    bucket       = "okoroafor-terraform-state"
    key          = "resume/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
    encrypt      = true
  }
}

provider "aws" {
  region = "us-east-1"
}

#S3 Bucket
module "s3_website" {
  source = "./modules/s3_website"

  bucket_name = "okoroafor-resume-bucket"
  environment = "dev"
}

#Lambda
module "lambda" {
  source = "./modules/lambda"

  apigw_arn     = module.api_gw.apigw_arn
  dynamodb_arn  = module.dynamodb.table_arn
  function_name = "resume_counter_lambda_function"
}

#API Gateway
module "api_gw" {
  source = "./modules/api_gw"

  lambda_invoke_arn = module.lambda.lambda_invoke_arn
  environment       = "dev"
}

#DynamoDB
module "dynamodb" {
  source = "./modules/dynamodb"
}
