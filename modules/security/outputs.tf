output "compute_sg_id" {
  description = "Compute security group ID"
  value       = aws_security_group.compute.id
}

output "database_sg_id" {
  description = "Database security group ID"
  value       = aws_security_group.database.id
}

output "lb_sg_id" {
  description = "Load balancer security group ID"
  value       = aws_security_group.lb.id
}

output "instance_profile_name" {
  description = "EC2 instance profile name"
  value       = aws_iam_instance_profile.ec2.name
}
