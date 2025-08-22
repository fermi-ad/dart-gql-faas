// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint

import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart' show StandardJsonPlugin;
import 'package:dart_gql_faas/src/schema/__generated__/to_clinks.data.gql.dart'
    show GToClinksData;
import 'package:dart_gql_faas/src/schema/__generated__/to_clinks.req.gql.dart'
    show GToClinksReq;
import 'package:dart_gql_faas/src/schema/__generated__/to_clinks.var.gql.dart'
    show GToClinksVars;
import 'package:dart_gql_faas/src/schema/__generated__/to_unix.data.gql.dart'
    show GToUnixData;
import 'package:dart_gql_faas/src/schema/__generated__/to_unix.req.gql.dart'
    show GToUnixReq;
import 'package:dart_gql_faas/src/schema/__generated__/to_unix.var.gql.dart'
    show GToUnixVars;
import 'package:ferry_exec/ferry_exec.dart';
import 'package:gql_code_builder_serializers/gql_code_builder_serializers.dart'
    show OperationSerializer;

part 'serializers.gql.g.dart';

final SerializersBuilder _serializersBuilder = _$serializers.toBuilder()
  ..add(OperationSerializer())
  ..addPlugin(StandardJsonPlugin());
@SerializersFor([
  GToClinksData,
  GToClinksReq,
  GToClinksVars,
  GToUnixData,
  GToUnixReq,
  GToUnixVars,
])
final Serializers serializers = _serializersBuilder.build();
