output "ingestor_function_url" {
  value = google_cloudfunctions2_function.process_raw_orders_events_function.service_config[0].uri
}
