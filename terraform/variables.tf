variable "instance_name" {
  description = "Name tag for the EC2 instance"
  type        = string
  default     = "ai-platform-ec2"
}

variable "instance_type" {
  description = "EC2 instance type (e.g., t3.micro, t3.small)"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "Amazon Machine Image ID (e.g., ami-0c02fb55956c7d316 for Amazon Linux 2023)"
  type        = string
  default     = "ami-0c02fb55956c7d316"
}

variable "subnet_id" {
  description = "VPC Subnet ID where instance will launch (uses default VPC)"
  type        = string
  default     = ""
}

variable "security_group_ids" {
  description = "Security group IDs for network access control (auto-created)"
  type        = list(string)
  default     = []
}

variable "enable_monitoring" {
  description = "Enable detailed CloudWatch monitoring"
  type        = bool
  default     = false
}

variable "root_volume_size" {
  description = "Size of root volume"
  type        = number
  default     = 20
}

variable "tags" {
  description = "Resource tags for organization and cost allocation"
  type        = map(string)
  default     = {}
}

