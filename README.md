# tfmodule-alicloud-kafka

Terraform module for managing Alibaba Cloud Kafka (Message Queue for Apache Kafka) instances, including consumer groups and topics.

## Features

- Create and manage Kafka instances with customizable specifications
- Support for both VPC and EIP/VPC deployment types
- Configure disk type (efficient cloud disk or SSD) and size
- Create and manage Kafka consumer groups
- Create and manage Kafka topics with partition configuration
- Support for local topics and compact topics
- Flexible instance creation with option to use existing instances

## Usage

### Basic Example
```hcl
module "kafka" {
  source = "github.com/xlsmartenterprise/tfmodule-alicloud-kafka"

  create               = true
  kafka_instance_name  = "my-kafka-instance"
  instance_type        = "alikafka"
  partition_num        = 50
  disk_type            = "1"  # SSD
  disk_size            = "500"
  io_max               = 20
  deploy_type          = "5"  # VPC instance
  vswitch_id           = "vsw-xxxxx"
  security_group_id    = "sg-xxxxx"
  paid_type            = "PostPaid"

  # Consumer Group
  consumer_id = "my-consumer-group"

  # Topic
  topic              = "my-topic"
  topic_partition_num = 12
  local_topic        = false
  compact_topic      = false
  topic_remark       = "My Kafka topic"
}
```

### Production Instance with SSD
```hcl
module "kafka_production" {
  source = "github.com/xlsmartenterprise/tfmodule-alicloud-kafka"

  create               = true
  kafka_instance_name  = "prod-kafka"
  instance_type        = "alikafka"
  partition_num        = 100
  disk_type            = "1"  # SSD
  disk_size            = "1000"
  io_max               = 60
  deploy_type          = "5"
  spec_type            = "professional"
  vswitch_id           = "vsw-xxxxx"
  security_group_id    = "sg-xxxxx"
  paid_type            = "PostPaid"

  consumer_id = "prod-consumer"
  topic       = "prod-events"
  topic_partition_num = 24
  compact_topic = true
  topic_remark  = "Production event stream"
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| create | Whether to create instance. If false, you can specify an existing instance by setting 'instance_id' | `bool` | `true` | no |
| kafka_instance_name | The specification of kafka instance name | `string` | `""` | no |
| instance_type | The specification of instance_type | `string` | `""` | no |
| partition_num | The number of partitions | `number` | `50` | no |
| disk_type | The disk type of the instance. 0: efficient cloud disk, 1: SSD | `string` | `"1"` | no |
| disk_size | The disk size of the instance. When modify this value, it only support adjust to a greater value | `string` | `"500"` | no |
| io_max | The peak traffic of the instance. Minimum value: 20, maximum value: 90. Required when spec_type is not used | `number` | n/a | yes |
| deploy_type | The deploy type of the instance. 4: eip/vpc instance, 5: vpc instance | `string` | `"5"` | no |
| vswitch_id | The specification of vswitch_id | `string` | `""` | no |
| spec_type | The specification of spec_type | `string` | `""` | no |
| paid_type | The specification of paid_type | `string` | `""` | no |
| security_group_id | A list of security group ids to associate with | `string` | `""` | no |
| consumer_id | The specification of kafka consumer_id | `string` | `""` | no |
| instance_id | The instance_id used to launch several kafka. If set, the 'create' will be ignored | `string` | `""` | no |
| topic | Name of the topic. Two topics on a single instance cannot have the same name | `string` | `""` | no |
| topic_partition_num | The number of partitions of the topic | `number` | `50` | no |
| local_topic | Whether the topic is localTopic or not | `bool` | `false` | no |
| compact_topic | Whether the topic is compactTopic or not | `bool` | `false` | no |
| topic_remark | This attribute is a concise description of topic | `string` | `""` | no |
| enable_auto_group | Whether to enable automatic group creation for Kafka consumers | `bool` | `true` | no |

## Outputs

| Name | Description |
|------|-------------|
| kafka_instance_id | The ID of the Kafka instance |
| kafka_end_point | The endpoint of the Kafka instance |
| kafka_domain_endpoint | The domain endpoint of the Kafka instance |
| kafka_consumer_group_id | The ID of the Kafka consumer group (format: instance_id:consumer_id) |
| kafka_consumer_group_consumer_id | The consumer ID of the Kafka consumer group |
| kafka_topic_id | The ID of the Kafka topic (format: instance_id:topic) |
| kafka_topic_name | The name of the Kafka topic |
| kafka_topic_partition_num | The number of partitions of the Kafka topic |
| kafka_topic_local_topic | Whether the Kafka topic is a local topic |
| kafka_topic_compact_topic | Whether the Kafka topic is a compact topic |
| this_kafka_instance_enable_auto_group | Whether auto group is enabled on the Kafka instance |

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.5.0 |
| alicloud | >= 1.260.1 |

## Changelog

See [CHANGELOG.md](./CHANGELOG.md) for version history and changes.