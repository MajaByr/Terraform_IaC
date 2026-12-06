# modules/s3_bucket/variables.tf

variable "bucket_name_prefix" {
  description = "Prefix of the bucket name"
  type        = string
}

variable "region" {
  description = "Region of the bucket, used in the bucket name and returned as an output"
  type        = string
}

variable "random_suffix" {
  description = "Random suffix that makes the bucket name globally unique"
  type        = string
}

variable "lifecycle_days" {
  description = "Number of days after which objects transition to the lifecycle storage class"
  type        = number
  default     = 90
}

variable "lifecycle_storage_class" {
  description = "Storage class that objects transition to"
  type        = string
  default     = "GLACIER"
}
