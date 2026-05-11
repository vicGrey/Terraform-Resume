output "apigw_arn" {
  value = aws_api_gateway_rest_api.resume_api.execution_arn
}

output "invoke_url" {
  value = "${aws_api_gateway_stage.resume_api_stage.invoke_url}/counter"
}