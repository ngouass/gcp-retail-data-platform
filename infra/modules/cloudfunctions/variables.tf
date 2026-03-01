
variable "project_id" {
  description = "The ID of the GCP project where GCS resources will be created."
  type        = string
}

variable "region" {
  description = "The region where the Cloud Function will be deployed."
  type        = string
}

variable "environment" {
  description = "The environment where GCS resources will be created."
  type        = string
}

variable "source_code_bucket" {
  description = "The name of the GCS bucket where Cloud Functions source code will be stored."
  type        = string
}

variable "source_code_ingestor_object" {
  description = "The name of the GCS object that contains the source code for the ingestor Cloud Function."
  type        = string
}

variable "pubsub_topic_raw_orders_events_name" {
  description = "The name of the Pub/Sub topic for raw orders events."
  type        = string
}

variable "pubsub_topic_raw_orders_events_id" {
  description = "The ID of the Pub/Sub topic for raw orders events."
  type        = string
}

variable "bigquery_raw_dataset" {
  description = "The name of the BigQuery dataset for raw data."
  type        = string
}

variable "bigquery_raw_orders_events_table" {
  description = "The name of the BigQuery table for raw orders events."
  type        = string
}

