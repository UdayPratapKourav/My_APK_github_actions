variable "name" {
  description = "Name prefix for the EC2 instance and its supporting resources."
  type        = string
}


variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.micro"
}

variable "vpc_id" {
  description = "VPC for the instance. Null selects the account's default VPC."
  type        = string
  default     = null
  nullable    = true
}

variable "subnet_id" {
  description = "Subnet for the instance. Null selects a subnet in the selected VPC."
  type        = string
  default     = null
  nullable    = true
}

variable "allowed_http_cidrs" {
  description = "CIDR ranges allowed to access the application over HTTP."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "ecr_repository_arn" {
  description = "ARN of the ECR repository from which the instance pulls images."
  type        = string
}

variable "tags" {
  description = "Tags applied to EC2 resources."
  type        = map(string)
  default     = {}
}
