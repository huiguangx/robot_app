// This is a generated file - do not edit.
//
// Generated from eame_app.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use emptyRequestDescriptor instead')
const EmptyRequest$json = {
  '1': 'EmptyRequest',
  '2': [
    {'1': 'sender_ip', '3': 1, '4': 1, '5': 9, '10': 'senderIp'},
  ],
};

/// Descriptor for `EmptyRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List emptyRequestDescriptor = $convert.base64Decode(
    'CgxFbXB0eVJlcXVlc3QSGwoJc2VuZGVyX2lwGAEgASgJUghzZW5kZXJJcA==');

@$core.Deprecated('Use resultDescriptor instead')
const Result$json = {
  '1': 'Result',
  '2': [
    {'1': 'code', '3': 1, '4': 1, '5': 7, '10': 'code'},
    {'1': 'message', '3': 2, '4': 1, '5': 9, '10': 'message'},
  ],
};

/// Descriptor for `Result`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resultDescriptor = $convert.base64Decode(
    'CgZSZXN1bHQSEgoEY29kZRgBIAEoB1IEY29kZRIYCgdtZXNzYWdlGAIgASgJUgdtZXNzYWdl');

@$core.Deprecated('Use deviceSNDescriptor instead')
const DeviceSN$json = {
  '1': 'DeviceSN',
  '2': [
    {'1': 'sn', '3': 1, '4': 1, '5': 9, '10': 'sn'},
  ],
};

/// Descriptor for `DeviceSN`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deviceSNDescriptor =
    $convert.base64Decode('CghEZXZpY2VTThIOCgJzbhgBIAEoCVICc24=');

@$core.Deprecated('Use versionNumDescriptor instead')
const VersionNum$json = {
  '1': 'VersionNum',
  '2': [
    {
      '1': 'result',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
    {'1': 'num', '3': 2, '4': 1, '5': 5, '10': 'num'},
  ],
};

/// Descriptor for `VersionNum`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List versionNumDescriptor = $convert.base64Decode(
    'CgpWZXJzaW9uTnVtEisKBnJlc3VsdBgBIAEoCzITLmVhbWVfenNfYXBwLlJlc3VsdFIGcmVzdW'
    'x0EhAKA251bRgCIAEoBVIDbnVt');

@$core.Deprecated('Use checkConfigsUpdateResponseDescriptor instead')
const CheckConfigsUpdateResponse$json = {
  '1': 'CheckConfigsUpdateResponse',
  '2': [
    {
      '1': 'result',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.eame_zs_app.Result',
      '10': 'result'
    },
    {'1': 'version', '3': 2, '4': 1, '5': 9, '10': 'version'},
  ],
};

/// Descriptor for `CheckConfigsUpdateResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List checkConfigsUpdateResponseDescriptor =
    $convert.base64Decode(
        'ChpDaGVja0NvbmZpZ3NVcGRhdGVSZXNwb25zZRIrCgZyZXN1bHQYASABKAsyEy5lYW1lX3pzX2'
        'FwcC5SZXN1bHRSBnJlc3VsdBIYCgd2ZXJzaW9uGAIgASgJUgd2ZXJzaW9u');
