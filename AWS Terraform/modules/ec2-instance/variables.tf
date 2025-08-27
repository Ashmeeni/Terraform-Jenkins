variable "ami" {
    description = "AMI ID"
    type = string
}

variable "instance_type" {
    description = "EC2 instance type"
    type = string
}

variable "subnet_id" {
    description = "Subnet ID"
    type = string
}

variable "env_name" {
    description = "Environment name"
    type = string
}

variable "instance_count" {
    description = "Number of EC2 instances"
    type = number
    default = 2
}

variable "additional_tags" {
    description = "Additional tags"
    type        = map(string)
    default     = {}
}