import 'package:nalelu/services/config_service.dart';

/// A config that needs no API. Accounts are off unless [config] says so.
class FixedConfigService extends ConfigService {
  FixedConfigService([this.config = const Config(enableAuth: false)]);

  final Config config;

  @override
  Future<Config> getConfig() async => config;
}
