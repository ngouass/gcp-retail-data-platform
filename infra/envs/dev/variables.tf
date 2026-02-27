variable "project_id" {
  description = "The ID of the GCP project where BigQuery resources will be created."
  type        = string
}

variable "region" {
  description = "The region where BigQuery resources will be created."
  type        = string
}

variable "location" {
  description = "The location where BigQuery resources will be created."
  type        = string
}

variable "environment" {
  description = "The environment where BigQuery resources will be created."
  type        = string
}
