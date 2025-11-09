import 'dart:convert';

import 'package:devlog/app_graphql/graphql_config.dart';
import 'package:devlog/models/api_response.dart';
import 'package:devlog/models/failure_model.dart';
import 'package:devlog/utilities/app_strings/app_strings.dart';
import 'package:flutter/material.dart';
import 'package:graphql_flutter/graphql_flutter.dart';

class GraphQLService {

  static GraphQLConfig graphqlConfig = GraphQLConfig();

  GraphQLClient client = graphqlConfig.clientToQuery();

  static Future<ApiResponse> callGraphQL({
    required String query,
    Map<String, dynamic>? variables,
    bool isMutation = false,
  }) async {
    try {
      final client = GraphQLConfig().clientToQuery();

      final options = isMutation
          ? MutationOptions(
              document: gql(query),
              variables: variables ?? {},
              fetchPolicy: FetchPolicy.noCache,
            )
          : QueryOptions(
              document: gql(query),
              variables: variables ?? {},
              fetchPolicy: FetchPolicy.noCache,
            );

      final result = isMutation
          ? await client.mutate(options as MutationOptions)
          : await client.query(options as QueryOptions);

      debugPrint("GraphQLDataResponse => ${result.hasException}");
      if (result.hasException) {

        String errorMessage = "Something went wrong";
        switch (result.exception.runtimeType) {
          case NetworkException:
            errorMessage =
                'Network error occurred. Please check your connection and try again.';
          case OperationException:
            errorMessage =
                MyAppString.loginRequired;
          case LinkException:
            errorMessage =
                MyAppString.loginRequired;
          case FormatException:
            errorMessage =
                'There was an error with the response format. Please check the response data.';
          case ServerException:
            errorMessage = 'Server error occurred. Please try again later.';
          case UnknownException:
            errorMessage = 'An unknown error occurred. Please try again.';
          case ResponseFormatException:
            errorMessage =
                'The server response format is invalid. Please check the server setup.';
          case HttpLinkServerException:
            errorMessage =
                MyAppString.loginRequired;
          case HttpLinkParserException:
            errorMessage =
                MyAppString.loginRequired;
          default:
            errorMessage =
                'An unexpected error occurred. Please try again later.';
        }

        debugPrint("GraphQL Error => $errorMessage");
        return ApiResponse(error: FailureModel(message: errorMessage));
      }

      if (result.data == null && result.data!["errors"] != null) {
        final errorMessages = result.data!["errors"][0]["message"];
        debugPrint("GraphQL Validation Error => $errorMessages");
        return ApiResponse(error: FailureModel(message: errorMessages));
      }

      return ApiResponse(data: result.data);
    } catch (e, stackTrace) {
      debugPrint("GraphQL Error => $e");
      debugPrint("StackTrace => $stackTrace");
      return ApiResponse(error: FailureModel(message: "Something went wrong."));
    }
  }

}