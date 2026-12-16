import 'package:flutter/widgets.dart';
import 'package:quotes_project/src/core/app/app.dart';
import 'package:quotes_project/src/core/utils/hive_servise.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveService.init();
  runApp(const App());
}
