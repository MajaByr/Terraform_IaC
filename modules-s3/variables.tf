# variables.tf

variable "regions" {
  description = "AWS regions to create buckets in: the first uses the default provider, the second the us_west_2 alias"
  type        = list(string)
  default     = ["us-east-1", "us-west-2"]
}

variable "bucket_name_prefix" {
  description = "Prefix for bucket names (lowercase letters, digits, hyphens)"
  type        = string
  default     = "multi-region-bucket"
}
