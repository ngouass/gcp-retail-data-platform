output "raw_orders_events_topic" {
  value = google_pubsub_topic.orders_events.name
}
