import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:movie_app/features/home/domain/entities/movie.dart';
import 'package:movie_app/features/onboarding/presentation/ui_screens/onboarding_screen.dart';

  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  var movieBox  =  Hive.box<Movie>('movies');
void main() async{

  
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
    await Hive.initFlutter();
    Hive.registerAdapter(MovieAdapter());
  await Hive.openBox<Movie>('movies');
  runApp(
      EasyLocalization(
        
        supportedLocales: [Locale('en'), Locale('ar')],
        path: 'assets/translations',
        fallbackLocale: Locale('en'),
         child:MyApp(),
        
      ),


  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      home: OnboardingScreen(),
    );
  }
}
