resource "google_cloudfunctions2_function" "process_raw_orders_events_function" {
  name        = "process_raw_orders_events_function_${var.environment}"
  location    = var.region
  project     = var.project_id
  description = "process and store raw orders events inside bigquery"

  event_trigger {
    trigger_region = var.region
    event_type     = "google.cloud.pubsub.topic.v1.messagePublished"
    pubsub_topic   = var.pubsub_topic_raw_orders_events_id
  }

  build_config {
    runtime     = "nodejs20"
    entry_point = "main"
    source {
      storage_source {
        bucket = var.source_code_bucket
        object = var.source_code_ingestor_object
      }
    }
  }

  service_config {
    timeout_seconds  = 60
    available_memory = "256M"
    environment_variables = {
      PUBSUB_TOPIC = var.pubsub_topic_raw_orders_events_name
      BQ_DATASET   = var.bigquery_raw_dataset
      BQ_TABLE     = var.bigquery_raw_orders_events_table
    }
  }
}
