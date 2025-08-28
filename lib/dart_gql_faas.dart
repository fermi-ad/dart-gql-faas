/// "Functions as a Service" API
///
/// This package provides a Dart object that communicates with the Control
/// Department's GraphQL "Functions as a Service" (FaaS) API.
library;

import 'package:ferry/ferry.dart';
import 'package:gql_http_link/gql_http_link.dart';

import 'package:dart_gql_faas/src/schema/__generated__/to_clinks.req.gql.dart';
import 'package:dart_gql_faas/src/schema/__generated__/to_clinks.data.gql.dart';
import 'package:dart_gql_faas/src/schema/__generated__/to_unix.req.gql.dart';
import 'package:dart_gql_faas/src/schema/__generated__/to_unix.data.gql.dart';

import 'dart:developer' as dev;

/// Abstract description of the API. Developers can use this as a base class
/// to derive classes that implement the API, mainly to provide mocked versions
/// that are used during unit testing.
abstract interface class FaasServiceAPI {
  Future<int> clinksToUnix(int clinks);
  Future<int?> unixToClinks(int time);
}

/// Official implemented of the FaaS API.
///
/// This object, using default parameters, communicates with the production
/// server using the FaaS GraphQL API.
final class FaasService implements FaasServiceAPI {
  final Client _q;

  static Map<String, String> _buildAuthHeader(String? jwt) =>
      jwt != null ? {"Authorization": "Bearer $jwt"} : {};

  /// Constructor. This creates the HTTP link needed to communicate with our
  /// GraphQL endpoint.
  ///
  /// [jwt] - the Java Web Token used for authorization. If no JWT is provided,
  ///         the API may limit what your application can do.
  /// [port] - An optional value for the port number of the service. If not
  ///          provided, it defaults to using the official production port.

  FaasService({String? jwt, int? port})
    : _q = Client(
        link: HttpLink(
          "https://acsys-proxy.fnal.gov:${port ?? 8001}/faas",
          defaultHeaders: _buildAuthHeader(jwt),
        ),
        cache: Cache(),
      );

  // Private helper function to handle all RPC calls.

  Future<Result> _rpc<TData, TVars, Result>(
    OperationRequest<TData, TVars> req, {
    Result Function(TData)? xlat,
  }) => _q
      .request(req)
      .map((v) {
        dev.log(v.toString());
        return v;
      })
      .firstWhere((response) => !response.loading)
      .then((value) {
        dev.log("_rpc received ${value.toString}");

        if (value.hasErrors) {
          if (value.linkException != null) {
            throw value.linkException!;
          } else if (value.graphqlErrors != null) {
            throw Exception(value.graphqlErrors);
          } else {
            throw Exception("unknown error");
          }
        } else {
          final data = value.data;

          if (data != null) {
            return xlat != null ? xlat(data) : data as Result;
          } else {
            throw Exception("no data was returned from request");
          }
        }
      });

  static int toUnixInt(GToUnixData data) => data.clinksToUnix;
  static int? toClinksInt(GToClinksData data) => data.unixToClinks;

  /// Implementation of [FaasServiceAPI.clinksToUnix].

  @override
  Future<int> clinksToUnix(int clinks) => _rpc(
    GToUnixReq((b) => b..vars.clinks = clinks),
    xlat: FaasService.toUnixInt,
  );

  /// Implementation of [FaasServiceAPI.unixToClinks].

  @override
  Future<int?> unixToClinks(int time) => _rpc(
    GToClinksReq((b) => b..vars.time = time),
    xlat: FaasService.toClinksInt,
  );
}
