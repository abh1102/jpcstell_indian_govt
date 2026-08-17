import 'package:flutter/material.dart';
import 'app.dart';
import 'app/config/api_config.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const JpcSteelApp());
  // false = STAGING
  // true  = PRODUCTION
  ApiConfig.useProduction = false;

}
