import 'package:flutter/foundation.dart';

import 'api_config_stub.dart'
    if (dart.library.io) 'api_config_io.dart'
    if (dart.library.html) 'api_config_web.dart';

/// Override at build time: flutter run --dart-define=API_BASE_URL=http://192.168.1.5:8000
const String _envBaseUrl = String.fromEnvironment('API_BASE_URL');

/// Resolves the FastAPI backend URL for the current platform.
String get apiBaseUrl {
  if (_envBaseUrl.isNotEmpty) return _envBaseUrl;
  if (kIsWeb) return 'http://127.0.0.1:8000';
  return platformBaseUrl();
}
