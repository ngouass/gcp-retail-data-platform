resource "google_pubsub_topic" "orders_events" {
  name                       = "raw-orders-events-${var.environment}"
  project                    = var.project_id
  message_retention_duration = "3600s" # 1 hour
}
