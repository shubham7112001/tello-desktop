import 'package:devlog/globals/global.dart';
import 'package:devlog/utilities/app_url_strings/url_string.dart';
import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class GraphQLConfig {
  static final AuthLink authLink = AuthLink(
    getToken: () async => 'Bearer ${AppGlobals.authToken}',
  );

  static final HttpLink httpLink = HttpLink(MyAppUrlString.graphql);

  final Link link = authLink.concat(httpLink);

  GraphQLClient clientToQuery() {
    return GraphQLClient(
      link: link,
      cache: GraphQLCache(),
    );
  }
}