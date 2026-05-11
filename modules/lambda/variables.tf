variable "apigw_arn" {
    description = "The source arn for the api gateway"
    type = string
}

variable "dynamodb_arn" {
    description = "Dynamdb arn for the resource"
    type = string
}

variable "function_name" {
    description = "Lambda function name"  
    type = string
}