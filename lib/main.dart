import 'package:flutter/material.dart';
import 'package:minecraft_mod_list/app.dart';
import 'package:minecraft_mod_list/common/network/dio_client.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(App(dio: DioClient.create()));
}
