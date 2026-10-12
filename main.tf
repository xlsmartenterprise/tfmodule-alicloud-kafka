resource "alicloud_alikafka_instance" "default" {
  count             = var.create ? 1 : 0
  name              = var.kafka_instance_name
  instance_type     = var.instance_type
  partition_num     = var.partition_num
  disk_type         = var.disk_type
  disk_size         = var.disk_size
  io_max            = var.io_max
  deploy_type       = var.deploy_type
  spec_type         = var.spec_type
  paid_type         = var.paid_type
  vswitch_id        = var.vswitch_id
  security_group    = var.security_group_id
  enable_auto_group = var.enable_auto_group
}

resource "alicloud_alikafka_consumer_group" "default" {
  consumer_id = var.consumer_id
  instance_id = var.instance_id != "" ? var.instance_id : concat(alicloud_alikafka_instance.default.*.id, [""])[0]
}

resource "alicloud_alikafka_topic" "default" {
  instance_id   = var.instance_id != "" ? var.instance_id : concat(alicloud_alikafka_instance.default.*.id, [""])[0]
  topic         = var.topic
  local_topic   = var.local_topic
  compact_topic = var.compact_topic
  partition_num = var.topic_partition_num
  remark        = var.topic_remark
}
