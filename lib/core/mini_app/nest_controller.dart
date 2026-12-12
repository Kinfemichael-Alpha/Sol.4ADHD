import 'package:flutter/foundation.dart';

import '../storage/key_value_store.dart';
import 'mini_app.dart';
import 'mini_app_registry.dart';

class NestController extends ChangeNotifier {
  NestController({required this.store, required this.registry});

  static const installedKey = 'nest.installed';
  static const onboardedKey = 'nest.onboarded';

  final KeyValueStore store;
  final MiniAppRegistry registry;

  List<String> _installedIds = const [];
  bool _onboarded = false;

  bool get onboarded => _onboarded;

  List<MiniApp> get installed => [
        for (final id in _installedIds)
          if (registry.byId(id) != null) registry.byId(id)!,
      ];

  bool isInstalled(String id) => _installedIds.contains(id);

  Future<void> load() async {
    _installedIds = await store.readList(installedKey);
    _onboarded = await store.readBool(onboardedKey);
    notifyListeners();
  }

  Future<void> install(String id) async {
    if (registry.byId(id) == null || isInstalled(id)) return;
    _installedIds = [..._installedIds, id];
    await store.writeList(installedKey, _installedIds);
    notifyListeners();
  }

  Future<void> remove(String id) async {
    if (!isInstalled(id)) return;
    _installedIds = _installedIds.where((e) => e != id).toList();
    await store.writeList(installedKey, _installedIds);
    notifyListeners();
  }

  Future<void> finishOnboarding({String? firstToolId}) async {
    if (firstToolId != null) await install(firstToolId);
    _onboarded = true;
    await store.writeBool(onboardedKey, true);
    notifyListeners();
  }

  Future<void> restartOnboarding() async {
    if (!_onboarded) return;
    _onboarded = false;
    await store.writeBool(onboardedKey, false);
    notifyListeners();
  }
}
