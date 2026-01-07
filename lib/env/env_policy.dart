import 'app_environment.dart';
import 'env_config.dart';

class EnvPolicy {
  static void validate(EnvConfig config) {
    if (config.environment == AppEnvironment.prod) {
      if (config.allowMockData) {
        throw Exception('ALLOW_MOCK_DATA cannot be true in production');
      }

      if (config.enableVerboseLogs) {
        throw Exception('ENABLE_VERBOSE_LOGS cannot be true in production');
      }
    }
  }
}