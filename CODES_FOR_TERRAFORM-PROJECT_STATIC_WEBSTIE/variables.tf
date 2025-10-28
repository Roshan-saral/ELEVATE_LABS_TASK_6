variable "region" {
  description = "AWS region for deployment"
  default     = "ap-south-1"
}

variable "bucket_name" {
  description = "Unique S3 bucket name"
  default     = "roshan-elevate-labs-website-terraform" # must be globally unique!
}
