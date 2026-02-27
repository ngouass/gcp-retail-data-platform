output "raw_dataset" {
  value = google_bigquery_dataset.raw.dataset_id
}

output "raw_orders_events_table" {
  value = google_bigquery_table.raw_orders_events.table_id
}
