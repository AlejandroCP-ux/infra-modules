output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.this.id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets, keyed by label"
  value       = { for k, s in aws_subnet.public : k => s.id }
}
