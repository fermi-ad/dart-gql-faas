/// "Functions as a Service" API
///
/// This package provides a Dart object that communicates with the Control
/// Department's GraphQL "Functions as a Service" (FaaS) API.
library;

import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:dart_gql_faas/src/schema/queries.dart';
import 'package:dart_gql_faas/src/schema/mutations.dart';
import 'dart:developer' as dev;

/// Abstract description of the API. Developers can use this as a base class
/// to derive classes that implement the API, mainly to provide mocked versions
/// that are used during unit testing.
abstract interface class FaasServiceAPI {
  Future<QueryResult> faasServiceInterface({
    required String function,
    required Map<String, dynamic> parameters,
  });
}

/// Official implemented of the FaaS API.
///
/// This object, using default parameters, communicates with the production
/// server using the FaaS GraphQL API.
final class FaasService implements FaasServiceAPI {
  //final Client _q;
  final ValueNotifier<GraphQLClient> _cl;

  static Map<String, String> _buildAuthHeader(String? jwt) =>
      jwt != null ? {"Authorization": "Bearer $jwt"} : {};

  // static Link _buildLink(String? jwt) {
  //   final _httpLink = HttpLink(uri)
  //   final _authLink = AuthLink(getToken: () async {
  //   return jwt != null ? 'Bearer $jwt' : null;
  //  });

  /// Constructor. This creates the HTTP link needed to communicate with our
  /// GraphQL endpoint.
  ///
  /// [jwt] - the Java Web Token used for authorization. If no JWT is provided,
  ///         the API may limit what your application can do.
  /// [port] - An optional value for the port number of the service. If not
  ///          provided, it defaults to using the official production port.

  // FaasService1({String? jwt, int? port})
  //   : _q = Client(
  //       link: HttpLink(
  //         "https://acsys-proxy.fnal.gov:${port ?? 8001}/faas",
  //         defaultHeaders: _buildAuthHeader(jwt),
  //       ),
  //       cache: Cache(),
  //     );

  FaasService({String? jwt, int? port})
    : _cl = ValueNotifier<GraphQLClient>(
        GraphQLClient(
          link: HttpLink(
            "https://acsys-proxy.fnal.gov:${port ?? 8001}/faas",
            defaultHeaders: _buildAuthHeader(jwt),
          ),
          cache: GraphQLCache(store: InMemoryStore()),
        ),
      );

  // Private helper function to handle all RPC calls.

  // Future<Result> _rpc<TData, TVars, Result>(
  //   OperationRequest<TData, TVars> req, {
  //   Result Function(TData)? xlat,
  // }) =>
  //     _q.request(req).firstWhere((response) => !response.loading).then((value) {
  //       if (value.hasErrors) {
  //         if (value.linkException != null) {
  //           throw value.linkException!;
  //         } else if (value.graphqlErrors != null) {
  //           throw Exception(value.graphqlErrors);
  //         } else {
  //           throw Exception("unknown error");
  //         }
  //       } else {
  //         final data = value.data;

  //         if (data != null) {
  //           return xlat != null ? xlat(data) : data as Result;
  //         } else {
  //           throw Exception("no data was returned from request");
  //         }
  //       }
  //     });

  // static int _toUnixInt(GToUnixData data) => data.clinksToUnix;
  // static int? _toClinksInt(GToClinksData data) => data.unixToClinks;
  // static List<SystemConfiguration> _toRetrieveSystems();

  // /// Implementation of [FaasServiceAPI.clinksToUnix].

  // @override
  // Future<int> clinksToUnix(int clinks) => _rpc(
  //   GToUnixReq((b) => b..vars.clinks = clinks),
  //   xlat: FaasService._toUnixInt,
  // );

  // /// Implementation of [FaasServiceAPI.unixToClinks].

  // @override
  // Future<int?> unixToClinks(int time) => _rpc(
  //   GToClinksReq((b) => b..vars.time = time),
  //   xlat: FaasService._toClinksInt,
  // );

  // //Implementation of [FaasServiceAPI.retrieveSystems].

  // @override
  // Future<List<SystemConfiguration>> retrieveSystems() => _rpc(
  //   GRetrieveSystemsReq((b) => b..vars.dev)
  //   xlat : FaasService._toRetrieveSystems(),
  // );

  // clinksToUnix(int clinks) {

  // }

  // faasFunctionRouter(String function, Map<String, dynamic> parameters) {
  //   if function == "clinksToUnix"
  //     clinksToUnix(parameters)

  // }

  // @override
  // Future<int> faasServiceInterface(String function, Map<String, dynamic> parameters) {
  //     faasFunctionRouter(function, parameters)
  // }

  Future<QueryResult> clinksToUnix({
    required Map<String, dynamic> parameters,
  }) async {
    dev.log("[DartGqlFaaS] clinksToUnix show $parameters");
    // Future<QueryResult> result = _doGraphQL(
    //   query: toUnix,
    //   withVariables: parameters,
    // );

    // result.then((res) {
    //   dev.log('show clinks to unix object original $res');
    //   dynamic out2 = res.data?['clinksToUnix'];
    //   dev.log("show clinks to unix data $out2");
    // });

    return _doGraphQLQuery(
      query: toUnix,
      withVariables: parameters,
    ); //.then((result) => result.data?['clinks']);
  }

  Future<QueryResult> unixToClinks({
    required Map<String, dynamic> parameters,
  }) async {
    dev.log("[DartGqlFaaS] unixToClinks show $parameters");
    Future<QueryResult> result = _doGraphQLQuery(
      query: toClinks,
      withVariables: parameters,
    );

    result.then((res) {
      dev.log('show unix to clinks object original $res');
      dynamic out2 = res.data?['unixToClinks'];
      dev.log("show unix to clinks data $out2");
    });

    return _doGraphQLQuery(query: toClinks, withVariables: parameters);
  }

  Future<QueryResult> retrieveSystems() async {
    dev.log("[DartGqlFaas] Retrieve Systems");
    return _doGraphQLQuery(query: systemsAll, withVariables: {});
  }

  Future<QueryResult> startScan({
    required Map<String, dynamic> parameters,
  }) async {
    dev.log("[DartGqlFaas] Start Scan - adjk - with parameters");
    Future<QueryResult> qs = _doGraphQLMutation(
      mutation: startScanWithParameters,
      withVariables: parameters,
    );
    qs.then((scans) {
      dynamic res = scans.data?['startScan'];
      dev.log('[DartGQLFaas] show start scan - adjk $res');
    });
    return _doGraphQLMutation(
      mutation: startScanWithParameters,
      withVariables: parameters,
    );
  }

  Future<QueryResult> verifyScanParameters({
    required Map<String, dynamic> parameters,
  }) async {
    dev.log(
      "[DartGqlFaas] Verify scan parameters - adjk - with parameters $parameters",
    );
    Future<QueryResult> qs = _doGraphQLMutation(
      mutation: scanParametersVerify,
      withVariables: parameters,
    );
    qs.then((scans) {
      dynamic res = scans.data?['verifyScanParameters'];
      dev.log('[DartGQLFaas] verify scan parameters - adjk $res');
    });
    return _doGraphQLMutation(
      mutation: scanParametersVerify,
      withVariables: parameters,
    );
  }

  Future<QueryResult> retrieveScans() async {
    dev.log("[DartGqlFaas] Retrieve Scans");
    return _doGraphQLQuery(query: scansAll, withVariables: {});
  }

  Future<QueryResult> retrieveScansBySystemId({
    required Map<String, dynamic> parameters,
  }) async {
    //dev.log("[DartGqlFaas] Retrieve Scans by System Id");
    //dev.log(
    //  "[DartGqlFaas] Retrieve Scans by System Id - Show parameters $parameters",
    //);
    Future<QueryResult> qs = _doGraphQLQuery(
      query: systemScans,
      withVariables: parameters,
    );
    qs.then((scans) {
      dynamic res = scans.data?['retrieveScansBySystemId'];
      //dev.log('[DartGQLFaas] show scans $res');
    });
    return _doGraphQLQuery(query: systemScans, withVariables: parameters);
  }

  Future<QueryResult> retrieveScanById({
    required Map<String, dynamic> parameters,
  }) async {
    return _doGraphQLQuery(query: scanById, withVariables: parameters);
  }

  Future<QueryResult> retrieveSystemById({
    required Map<String, dynamic> parameters,
  }) async {
    return _doGraphQLQuery(query: systemById, withVariables: parameters);
  }

  Future<QueryResult> retrieveScannerConfigBySystemIdAndScannerType({
    required Map<String, dynamic> parameters,
  }) async {
    return _doGraphQLQuery(
      query: scannerConfigBySystemIdAndScannerType,
      withVariables: parameters,
    );
  }

  Future<QueryResult> retrieveScanProgress({
    required Map<String, dynamic> parameters,
  }) async {
    Future<QueryResult> qs = _doGraphQLQuery(
      query: progressDuringScan,
      withVariables: parameters,
    );
    //dev.log("show parameters $parameters");
    qs.then((scans) {
      dynamic res = scans.data?['retrieveScanProgress'];
      dev.log('[DartGQLFaas] show scan progress value $res');
    });

    return _doGraphQLQuery(
      query: progressDuringScan,
      withVariables: parameters,
    );
  }

  Future<QueryResult> retrieveScanResults() async {
    dev.log("[DartGqlFaas] Retrieve Scan Results");
    return _doGraphQLQuery(query: scanResultsAll, withVariables: {});
  }

  Future<QueryResult> retrieveScanResultIndividual({
    required Map<String, dynamic> parameters,
  }) async {
    dev.log("[DartGqlFaas] Retrieve Scan Results");

    return _doGraphQLQuery(
      query: scanResultIndividual,
      withVariables: parameters,
    );
  }

  Future<QueryResult> _doGraphQLQuery({
    required String query,
    required Map<String, dynamic> withVariables,
  }) async {
    dev.log("[DartGqlFaas] _doGraphQL Trying $query");
    final QueryOptions options = QueryOptions(
      document: gql(query),
      variables: withVariables,
      fetchPolicy: FetchPolicy.noCache,
    );

    final QueryResult result = await _cl.value.query(options);

    if (result.hasException) {
      if (result.exception?.linkException != null) {
        dev.log(
          "[DartGqlFaas] Show link exception ${result.exception.toString()}",
        );
        throw Exception(result.exception?.linkException);
      } else if (result.exception?.graphqlErrors != null) {
        throw Exception(result.exception?.graphqlErrors);
      } else {
        return Future.error(
          "The query request to $result returned an exception.  Please refer to the developer console for more detail.",
        );
      }
    } else {
      return result;
    }
  }

  Future<QueryResult> _doGraphQLMutation({
    required String mutation,
    required Map<String, dynamic> withVariables,
  }) async {
    dev.log("[DartGqlFaas] _doGraphQL Trying $mutation");
    final MutationOptions options = MutationOptions(
      document: gql(mutation),
      variables: withVariables,
      fetchPolicy: FetchPolicy.noCache,
    );

    final QueryResult result = await _cl.value.mutate(options);

    if (result.hasException) {
      if (result.exception?.linkException != null) {
        dev.log(
          "[DartGqlFaas] Show link exception ${result.exception.toString()}",
        );
        throw Exception(result.exception?.linkException);
      } else if (result.exception?.graphqlErrors != null) {
        throw Exception(result.exception?.graphqlErrors);
      } else {
        return Future.error(
          "The mutation request to $result returned an exception.  Please refer to the developer console for more detail.",
        );
      }
    } else {
      return result;
    }
  }

  Future<QueryResult> faasServiceRouter(
    String function,
    Map<String, dynamic> parameters,
  ) {
    //dev.log("[DartGqlFaaS] faasServiceRouter");
    //dev.log("DartGqlFaaS] faasServiceRouter Show parameters $parameters");
    if (function == "clinksToUnix") {
      dev.log("FaasServiceRouter routing to clinkstounix");
      return clinksToUnix(parameters: parameters);
    }
    if (function == "unixToClinks") {
      dev.log("FaasServiceRouter routing to unixtoclinks");
      return unixToClinks(parameters: parameters);
    }
    if (function == "retrieveSystems") {
      return retrieveSystems();
    }
    if (function == "startScan") {
      dev.log("FaasServiceRouter routing to startScan");
      return startScan(parameters: parameters);
    }
    if (function == "verifyScanParameters") {
      dev.log("FaasServiceRouter routing to verifyScanParameters");
      return verifyScanParameters(parameters: parameters);
    }
    if (function == "retrieveScans") {
      //dev.log("FaasServiceRouter routing to retrieveScan");
      return retrieveScans();
    }
    if (function == "retrieveScansBySystemId") {
      //dev.log(
      //  "FaasServiceRouter routing to retrieveScanBySystemId with parameters $parameters",
      //);
      return retrieveScansBySystemId(parameters: parameters);
    }
    if (function == "retrieveScanById") {
      dev.log("FaasServiceRouter Made it to retrieveScanById");
      return retrieveScanById(parameters: parameters);
    }
    if (function == "retrieveScannerConfigBySystemIdAndScannerType") {
      //dev.log(
      //  "[DartGqlFaaS] FaasServiceRouter Made it to retrieveScannerConfigBySystemIdAndScannerType",
      //);
      return retrieveScannerConfigBySystemIdAndScannerType(
        parameters: parameters,
      );
    }
    if (function == "retrieveProgress") {
      dev.log("FaasServiceRouter Made it to retrievePctValues");
      return retrieveScanProgress(parameters: parameters);
    }
    if (function == "retrieveScanResults") {
      dev.log("FaasServiceRouter Made it to retrieveScanResults");
      return retrieveScanResults();
    }
    if (function == "retrieveScanResultIndividual") {
      dev.log("FaasServiceRouter Made it to retrieveScanResultIndividual");
      return retrieveScanResultIndividual(parameters: parameters);
    } else {
      return Future.error("The function name provided, is not valid.");
    }
  }

  @override
  Future<QueryResult> faasServiceInterface({
    required String function,
    required Map<String, dynamic> parameters,
  }) {
    dev.log("[DartGqlFaaS] faasServiceRouter Show parameters $parameters");
    return faasServiceRouter(function, parameters);
  }
}
