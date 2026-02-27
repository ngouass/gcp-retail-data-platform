output "source_code_bucket" {
  value = google_storage_bucket.source_code_bucket.name
}

output "source_code_ingestor_object" {
  value = google_storage_bucket_object.raw_events_ingestor.name
}
