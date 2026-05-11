resource "aws_api_gateway_rest_api" "resume_api" {
  name        = "resumeapi"
  description = "api for my resume"
}

resource "aws_api_gateway_resource" "resume_api_resource" {
  rest_api_id = aws_api_gateway_rest_api.resume_api.id
  parent_id   = aws_api_gateway_rest_api.resume_api.root_resource_id
  path_part   = "counter"
}

resource "aws_api_gateway_method" "resume_api_method" {
  rest_api_id   = aws_api_gateway_rest_api.resume_api.id
  resource_id   = aws_api_gateway_resource.resume_api_resource.id
  http_method   = "GET"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "resume_api_integration" {
  rest_api_id             = aws_api_gateway_rest_api.resume_api.id
  resource_id             = aws_api_gateway_resource.resume_api_resource.id
  http_method             = aws_api_gateway_method.resume_api_method.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = var.lambda_invoke_arn
}

resource "aws_api_gateway_deployment" "resume_api_deployment" {
  rest_api_id = aws_api_gateway_rest_api.resume_api.id

  depends_on = [
    aws_api_gateway_integration.resume_api_integration
  ]

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_api_gateway_stage" "resume_api_stage" {
  deployment_id = aws_api_gateway_deployment.resume_api_deployment.id
  rest_api_id   = aws_api_gateway_rest_api.resume_api.id
  stage_name    = var.environment
}

output "api_url" {
  value = "${aws_api_gateway_stage.resume_api_stage.invoke_url}/counter"
}