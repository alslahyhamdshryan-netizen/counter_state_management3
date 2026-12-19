import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'pages.dart';
class PTMSApp extends StatelessWidget {
 const PTMSApp({super.key});
 @override Widget build(BuildContext context)=>GetMaterialApp(
  title:'PTMS',debugShowCheckedModeBanner:false,locale:const Locale('ar'),fallbackLocale:const Locale('en'),
  translations:PTMSTranslations(),theme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:const Color(0xff17365d)),useMaterial3:true),
  darkTheme:ThemeData(colorScheme:ColorScheme.fromSeed(seedColor:const Color(0xff17365d),brightness:Brightness.dark),useMaterial3:true),
  home:const MainShell());
}
class PTMSTranslations extends Translations {
 @override Map<String,Map<String,String>> get keys=>{'ar':{'dashboard':'الرئيسية','properties':'العقارات','tenants':'المستأجرون','contracts':'العقود','finance':'المالية','settings':'الإعدادات'},'en':{'dashboard':'Dashboard','properties':'Properties','tenants':'Tenants','contracts':'Contracts','finance':'Finance','settings':'Settings'}};
}
