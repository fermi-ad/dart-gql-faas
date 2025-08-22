library;

import 'package:ferry/ferry.dart';
import 'package:gql_http_link/gql_http_link.dart';

import 'package:dart_gql_faas/src/schema/__generated__/to_clinks.req.gql.dart';
import 'package:dart_gql_faas/src/schema/__generated__/to_unix.req.gql.dart';

abstract interface class FaasServiceAPI {
  Future<int?> clinksToUnix(int clinks);
  Future<int> unixToClinks(int time);
}

final class FaasService implements FaasServiceAPI {
  final Client _q;

  static Map<String, String> _buildAuthHeader(String? jwt) =>
      jwt != null ? {"Authorization": "Bearer $jwt"} : {};

  // Constructor. This creates the HTTP link needed to communicate with our
  // GraphQL endpoint.

  FaasService({String? jwt})
    : _q = Client(
        link: HttpLink(
          "https://acsys-proxy.fnal.gov:8001/faas",
          defaultHeaders: _buildAuthHeader(jwt),
        ),
        cache: Cache(),
      );

  Future<Result> _rpc<TData, TVars, Result>(
    OperationRequest<TData, TVars> req, {
    Result Function(TData)? xlat,
  }) => _q.request(req).where((response) => !response.loading).first.then((
    value,
  ) {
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

  @override
  Future<int?> clinksToUnix(int clinks) =>
      _rpc(GToUnixReq((b) => b..vars.clinks = clinks));

  @override
  Future<int> unixToClinks(int time) =>
      _rpc(GToClinksReq((b) => b..vars.time = time));
}

// TODO: Export any libraries intended for clients of this package.
