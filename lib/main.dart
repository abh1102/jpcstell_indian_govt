import 'package:flutter/material.dart';
import 'app.dart';
import 'app/config/api_config.dart';
import 'app/services/storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // false = STAGING
  // true  = PRODUCTION
  ApiConfig.useProduction = false;

  // Initialize SharedPreferences before the app starts
  await StorageService().init();

  runApp(const JpcSteelApp());
}
