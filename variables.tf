variable "name_prefix" {
  description = "Name prefix for resources"
  type        = string
  default     = "tf-jenkins"
}

variable "vpc_cidr" {
  description = "VPC CIDR (RFC1918)"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "Public subnet CIDRs"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "allowed_ssh_cidr" {
  description = "CIDR allowed to SSH to the instance (22/tcp)"
  type        = string
  default     = "0.0.0.0/0" # CHANGE to your_IP/32
}

variable "allowed_jenkins_cidr" {
  description = "CIDR allowed to reach Jenkins UI (8080/tcp)"
  type        = string
  default     = "0.0.0.0/0" # CHANGE to your_IP/32 or corp CIDR
}

variable "instance_type" {
  description = "EC2 instance type for Jenkins"
  type        = string
  default     = "t3.micro"
}

variable "jenkins_port" {
  description = "Jenkins port"
  type        = number
  default     = 8080
}

variable "create_key_pair" {
  description = "Create a key pair from provided public_key"
  type        = bool
  default     = false
}

variable "key_pair_name" {
  description = "Key pair name (if create_key_pair = true)"
  type        = string
  default     = "tf-jenkins-key"
}

variable "public_key" {
  description = "SSH public key material (if creating key pair)"
  type        = string
  default     = ""
}

variable "existing_key_name" {
  description = "Existing key pair name (ignored if create_key_pair=true)"
  type        = string
  default     = ""
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
  default = {
    Project = "Terraform-Jenkins"
    Managed = "Terraform"
  }
}
