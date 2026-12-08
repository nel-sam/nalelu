import 'package:nalelu/services/config_service.dart';

class ConfigState {
  const ConfigState({
    this.config = const Config(),
    this.isLoaded = false,
    this.loadError,
  });

  final Config config;
  final bool isLoaded;
  final String? loadError;
}
