import 'package:fbrinvoices/Controller/loginrepo.dart';
import 'package:fbrinvoices/Firebase/firebaseinit.dart';
import 'package:fbrinvoices/Views/Dashboard/Models/Dashboardkeycount.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'BottomNavigationbar/bottomnavigationbar.dart';
import 'Controller/invoice_trend.dart';
import 'Controller/reportcontroller.dart';
import 'Core/Prefrences.dart';
import 'Views/Dashboard/repo/fbrcountrepo.dart';

import 'Views/Notification/Controller/notificationrepo.dart';

import 'Views/splashsacreen.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
 await  Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );



  await Firebaseservice.initialize();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.dark,
      statusBarColor: Colors.transparent,
    ),
  );
  await AppPreferences.initializeSharedPrefs();
  runApp(
    MultiProvider(
      providers: [
        /// ✅ INVOICE PROVIDER (ADD THIS)
        ChangeNotifierProvider(
          create: (_) => InvoiceProvider(),
        ),
        /// LOGIN PROVIDER
        ChangeNotifierProvider(
          create: (_) => LoginApi(),
        ),

        /// FBR COUNT PROVIDER
        ChangeNotifierProvider(
          create: (_) => Fbrcountrepo(),
        ),

        /// APP PROVIDER
        ChangeNotifierProvider(
          create: (_) => AppProvider(),
        ),
        ChangeNotifierProvider(create: (_)=>Notificationrepo()),
        ChangeNotifierProvider(create: (_)=>Reportcontroller())
      ],

      child: const MyApp(),
    ),
  );
}

/// CHANGE NOTIFIER CLASS
class AppProvider extends ChangeNotifier {

  int currentIndex = 0;

  void changeIndex(int index) {
    currentIndex = index;
    notifyListeners();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Flutter Demo',

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
      ),

      home: AppPreferences.getBool(AppPreferences.isLoggedIn)
          ? const MainScreen()
          : const SplashScreen(),
    );
  }
}
///