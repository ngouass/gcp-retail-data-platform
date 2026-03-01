provider "google" {
  project = var.project_id
  region  = var.region
}

module "bigquery" {
  source      = "../../modules/bigquery"
  project_id  = var.project_id
  location    = var.location
  environment = var.environment
}

module "gcs" {
  source      = "../../modules/gcs"
  project_id  = var.project_id
  location    = var.location
  environment = var.environment
}

module "pubsub" {
  source      = "../../modules/pubsub"
  project_id  = var.project_id
  location    = var.location
  environment = var.environment
}

module "cloudfunctions" {
  source                              = "../../modules/cloudfunctions"
  project_id                          = var.project_id
  region                              = var.region
  environment                         = var.environment
  source_code_bucket                  = module.gcs.source_code_bucket
  source_code_ingestor_object         = module.gcs.source_code_ingestor_object
  pubsub_topic_raw_orders_events_id   = module.pubsub.raw_orders_events_topic_id
  pubsub_topic_raw_orders_events_name = module.pubsub.raw_orders_events_topic_name
  bigquery_raw_dataset                = module.bigquery.raw_dataset
  bigquery_raw_orders_events_table    = module.bigquery.raw_orders_events_table
}


