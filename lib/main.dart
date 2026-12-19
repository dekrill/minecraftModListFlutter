import 'package:flutter/material.dart';
import 'package:minecraft_mod_list/app.dart';
import 'package:minecraft_mod_list/common/network/dio_client.dart';
import 'package:minecraft_mod_list/common/settings/settings_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settings = await SettingsStorage.create();
  runApp(App(dio: DioClient.create(), settings: settings));
}
