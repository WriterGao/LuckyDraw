import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucky_draw/services/lottery_service.dart';
import 'package:lucky_draw/services/settings_service.dart';
import 'package:lucky_draw/pages/lottery_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LotteryService()),
        ChangeNotifierProvider(create: (_) => SettingsService()),
      ],
      child: MaterialApp(
        title: 'Lucky Draw',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.purple,
          visualDensity: VisualDensity.adaptivePlatformDensity,
          fontFamily: 'CustomFont',
        ),
        home: const LotteryPage(),
      ),
    );
  }
}