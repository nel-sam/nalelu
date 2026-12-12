import 'package:nalelu/services/config_service.dart';

/// Returns a fixed config instead of calling the API, so flows don't depend on
/// the network or on whether auth is enabled remotely.
class LocalConfigService extends ConfigService {
  LocalConfigService([this.config = const Config()]);

  final Config config;

  @override
  Future<Config> getConfig() async => config;
}
