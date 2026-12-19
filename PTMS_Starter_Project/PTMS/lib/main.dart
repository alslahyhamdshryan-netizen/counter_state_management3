import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app.dart';
import 'database.dart';
import 'obligations.dart';
Future<void> main() async {
 WidgetsFlutterBinding.ensureInitialized();
 await PTMSDatabase.instance.db;
 await ObligationEngine().process();
 runApp(const PTMSApp());
}
