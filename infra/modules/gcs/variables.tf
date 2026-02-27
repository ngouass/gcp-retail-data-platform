
variable "project_id" {
  description = "The ID of the GCP project where GCS resources will be created."
  type        = string
}

variable "location" {
  description = "The location where GCS resources will be created."
  type        = string
}

variable "environment" {
  description = "The environment where GCS resources will be created."
  type        = string
}
