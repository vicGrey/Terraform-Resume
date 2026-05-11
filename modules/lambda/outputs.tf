output "lambda_invoke_arn" {
  value = aws_lambda_function.resume_counter_function.invoke_arn
}