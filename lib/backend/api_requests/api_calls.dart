import 'dart:convert';
import 'package:flutter/foundation.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_commons/api_requests/api_manager.dart';


export 'package:ff_commons/api_requests/api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start Qafila Platform API Group Code

class QafilaPlatformAPIGroup {
  static String getBaseUrl() =>
      'ep-green-river-a2xtxham.eu-central-1.pg.koyeb.app';
  static Map<String, String> headers = {};
  static BasicHealthCheckCall basicHealthCheckCall = BasicHealthCheckCall();
  static DetailedHealthCheckCall detailedHealthCheckCall =
      DetailedHealthCheckCall();
}

class BasicHealthCheckCall {
  Future<ApiCallResponse> call() async {
    final baseUrl = QafilaPlatformAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Basic health check',
      apiUrl: '$baseUrl/health',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DetailedHealthCheckCall {
  Future<ApiCallResponse> call() async {
    final baseUrl = QafilaPlatformAPIGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      callName: 'Detailed health check',
      apiUrl: '$baseUrl/health/detailed',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End Qafila Platform API Group Code

String _toEncodable(dynamic item) {
  if (item is DocumentReference) {
    return item.path;
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      debugPrint('List serialization failed. Returning empty list.');
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      debugPrint('Json serialization failed. Returning empty json.');
    }
    return isList ? '[]' : '{}';
  }
}
