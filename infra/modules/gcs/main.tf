resource "google_storage_bucket" "source_code_bucket" {
  name                        = "source-code-bucket-${var.environment}"
  location                    = var.location
  project                     = var.project_id
  force_destroy               = true
  uniform_bucket_level_access = true
}

resource "google_storage_bucket_object" "raw_events_ingestor" {
  name   = "ingestor_v4.zip"
  bucket = google_storage_bucket.source_code_bucket.name
  source = "../../../services/ingestion-functions/ingestor/ingestor.zip"
}
