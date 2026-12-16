variable "ecr_repository_name" {
  description = "Name of the ECR repository used to store application images."
  type        = string
  default     = "my-apk-app"
}

variable "ec2_name" {
  description = "Name assigned to the EC2 deployment instance."
  type        = string
  default     = "my-apk-deployment"
}

variable "instance_type" {
  description = "EC2 instance type for the deployment host."
  type        = string
  default     = "t3.micro"
}

variable "vpc_id" {
  description = "VPC for the deployment host. Defaults to the AWS account's default VPC."
  type        = string
  default     = null
  nullable    = true
}

variable "subnet_id" {
  description = "Subnet for the deployment host. Defaults to a subnet in the selected VPC."
  type        = string
  default     = null
  nullable    = true
}

variable "allowed_http_cidrs" {
  description = "CIDR ranges allowed to access the application over HTTP."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}
