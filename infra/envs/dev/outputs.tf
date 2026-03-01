output "raw_dataset" {
  value = module.bigquery.raw_dataset
}

output "ingestor_function_url" {
  value = module.cloudfunctions.ingestor_function_url
}


output "raw_orders_events_topic_name" {
  value = module.pubsub.raw_orders_events_topic_name
}
