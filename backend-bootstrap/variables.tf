variable "bucket_name" {
  description = "Name for the Terraform state bucket"
  type        = string
}

variable "aws_region" {
  description = "Region for the state bucket"
  type        = string
  default     = "ap-south-1"
}
