resource "google_bigquery_dataset" "raw" {
  dataset_id = "raw_${var.environment}"
  project    = var.project_id
  location   = var.location
}

resource "google_bigquery_table" "raw_orders_events" {
  dataset_id = google_bigquery_dataset.raw.dataset_id
  table_id   = "raw_orders_events"
  project    = var.project_id

  time_partitioning {
    type  = "DAY"
    field = "ingestion_ts"
  }

  schema = <<EOF
    [
      {
        "name": "event_id",
        "type": "STRING",
        "mode": "NULLABLE"
      },
      {
        "name": "event_type",
        "type": "STRING",
        "mode": "NULLABLE"
      },
      {
        "name": "event_ts",
        "type": "TIMESTAMP",
        "mode": "NULLABLE"
      },
      {
        "name": "ingestion_ts",
        "type": "TIMESTAMP",
        "mode": "REQUIRED"
      },
      {
        "name": "payload",
        "type": "STRING",
        "mode": "REQUIRED"
      }
    ]
  EOF
}
