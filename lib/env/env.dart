// single public entry point
import 'dart_define_env.dart';
import 'env_config.dart';
import 'env_policy.dart';

late final EnvConfig env;

void loadEnv() {
  final config = DartDefineEnv.load();
  EnvPolicy.validate(config);
  env = config;
}