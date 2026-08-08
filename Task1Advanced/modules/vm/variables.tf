variable "vm_name" {
  description = "Name of the virtual machine"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "image_id" {
  description = "AMI ID"
  type        = string
}

variable "subnet_id" {
  description = "ID of the subnet"
  type        = string
}

variable "public_ssh_key_path" {
  description = "Path to public SSH key"
  type        = string
}

variable "zone" {
  description = "Availability zone"
  type        = string
}

variable "additional_disk_size" {
  description = "Size of additional disk in GB (0 = no disk)"
  type        = number
}

variable "environment" {
  description = "Environment name (dev/stage/prod)"
  type        = string
}

variable "user_data" {
  description = "User data script for EC2 initialization"
  type        = string
}