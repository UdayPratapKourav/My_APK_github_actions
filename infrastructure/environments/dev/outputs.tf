output "ecr_repository_url" {
  description = "URI used to tag and push application images."
  value       = module.ecr.repository_url
}

output "ec2_instance_id" {
  description = "ID of the EC2 deployment host."
  value       = module.ec2.instance_id
}

output "ec2_public_ip" {
  description = "Public IP address of the EC2 deployment host."
  value       = module.ec2.public_ip
}
