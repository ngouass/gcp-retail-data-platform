output "raw_orders_events_topic_name" {
  value = google_pubsub_topic.orders_events.name
}

output "raw_orders_events_topic_id" {
  value = google_pubsub_topic.orders_events.id
}
