import '/flutter_flow/flutter_flow_util.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'settings_widget.dart' show SettingsWidget;
import 'package:flutter/material.dart';

class SettingsModel extends FlutterFlowModel<SettingsWidget> {
  // State field(s) for SwitchListTile widget.
  bool? switchListTileValue1;
  // State field(s) for SwitchListTile widget.
  bool? switchListTileValue2;
  // State field(s) for SwitchListTile widget.
  bool? switchListTileValue3;

  bool isSaving = false;
  bool loadSettingsFailed = false;

  /// Returns false if preferences could not be read.
  Future<bool> loadSettings() async {
    loadSettingsFailed = false;
    try {
      final prefs = await SharedPreferences.getInstance();
      switchListTileValue1 = prefs.getBool('ff_pushNotifications') ?? true;
      switchListTileValue2 = prefs.getBool('ff_emailNotifications') ?? true;
      switchListTileValue3 = prefs.getBool('ff_locationServices') ?? true;
      return true;
    } catch (e, st) {
      debugPrint('SettingsModel.loadSettings: $e\n$st');
      loadSettingsFailed = true;
      return false;
    }
  }

  /// Returns false if preferences could not be written.
  Future<bool> saveSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('ff_pushNotifications', switchListTileValue1 ?? true);
      await prefs.setBool('ff_emailNotifications', switchListTileValue2 ?? true);
      await prefs.setBool('ff_locationServices', switchListTileValue3 ?? true);
      return true;
    } catch (e, st) {
      debugPrint('SettingsModel.saveSettings: $e\n$st');
      return false;
    }
  }

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
