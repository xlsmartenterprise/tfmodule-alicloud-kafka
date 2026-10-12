# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.1] - 2026-10-12

### Added
- Support for `enable_auto_group` attribute on `alicloud_alikafka_instance` resource to prevent state drift
- New output `this_kafka_instance_enable_auto_group`

## [1.0.0] - 2026-01-27

### Added
- Initial release of Kafka module
- Support for creating Alibaba Cloud Kafka instances
- Configurable instance specifications (instance_type, partition_num, disk_type, disk_size, io_max)
- Support for VPC and EIP/VPC deployment types (deploy_type)
- Consumer group management with custom consumer IDs
- Topic creation and management with configurable partition numbers
- Support for local topics (local_topic parameter)
- Support for compact topics (compact_topic parameter)
- Option to use existing Kafka instances via instance_id parameter
- Comprehensive output values for instance, consumer group, and topic details
- Support for both PostPaid and PrePaid billing models (paid_type)
- Security group association for Kafka instances
- VSwitch configuration for network deployment
- Topic remarks and descriptions support