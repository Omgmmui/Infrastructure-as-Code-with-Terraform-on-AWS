output "db_endpoint" {
  description = "RDS endpoint"
  value       = aws_db_instance.main.endpoint
}

output "db_name" {
  description = "RDS database name"
  value       = aws_db_instance.main.db_name
}

output "db_port" {
  description = "RDS port"
  value       = aws_db_instance.main.port
}

output "db_arn" {
  description = "RDS ARN"
  value       = aws_db_instance.main.arn
}
