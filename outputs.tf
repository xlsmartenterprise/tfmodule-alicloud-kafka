output "kafka_instance_id" {
  description = "The ID of the Kafka instance"
  value       = try(alicloud_alikafka_instance.default[0].id, "")
}

output "kafka_end_point" {
  description = "The endpoint of the Kafka instance"
  value       = try(alicloud_alikafka_instance.default[0].end_point, "")
}

output "kafka_domain_endpoint" {
  description = "The domain endpoint of the Kafka instance"
  value       = try(alicloud_alikafka_instance.default[0].domain_endpoint, "")
}

output "kafka_consumer_group_id" {
  description = "The ID of the Kafka consumer group (format: instance_id:consumer_id)"
  value       = try(alicloud_alikafka_consumer_group.default.id, "")
}

output "kafka_consumer_group_consumer_id" {
  description = "The consumer ID of the Kafka consumer group"
  value       = try(alicloud_alikafka_consumer_group.default.consumer_id, "")
}

output "kafka_topic_id" {
  description = "The ID of the Kafka topic (format: instance_id:topic)"
  value       = try(alicloud_alikafka_topic.default.id, "")
}

output "kafka_topic_name" {
  description = "The name of the Kafka topic"
  value       = try(alicloud_alikafka_topic.default.topic, "")
}

output "kafka_topic_partition_num" {
  description = "The number of partitions of the Kafka topic"
  value       = try(alicloud_alikafka_topic.default.partition_num, 0)
}

output "kafka_topic_local_topic" {
  description = "Whether the Kafka topic is a local topic"
  value       = try(alicloud_alikafka_topic.default.local_topic, false)
}

output "kafka_topic_compact_topic" {
  description = "Whether the Kafka topic is a compact topic"
  value       = try(alicloud_alikafka_topic.default.compact_topic, false)
}

output "this_kafka_instance_enable_auto_group" {
  description = "Whether auto group is enabled on the Kafka instance."
  value       = try(alicloud_alikafka_instance.default[0].enable_auto_group, null)
}
