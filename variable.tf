variable "ami" {
  description = "ami"
  type        = string
  default     = "ami-0e5df6fd7455a69b3"

}
variable "instance_type" {
  description = "instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "key pair name"
  type        = string
  default     = "edwynowltd"
}

variable "environment" {
  description = "environment"
  type        = string
  default     = "dev"
}
variable "subnet_ids" {
  description = "subnet ids"
  type        = list(string)
  default     = ["subnet-053d5d901b8ede290", "subnet-044367c41a906ef20", "subnet-06b6ea903e5a1feab"]
}

variable "vpc_id" {
  description = "vpc id"
  type        = string
  default     = "vpc-0c6f63d6205bb69b8"
}