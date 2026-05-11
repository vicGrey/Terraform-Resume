variable "lambda_invoke_arn" {
  description = "Lambda function invoke arn"
  type        = string
}

variable "environment" {
  description = "Environment tag for the API GW"
  type        = string
  default     = "dev"
}