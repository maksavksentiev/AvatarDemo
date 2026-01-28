import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:avatar_demo/getx/pages/avatar_page_getx.dart';
import 'package:avatar_demo/provider/pages/avatar_page_provider.dart';
import 'package:avatar_demo/provider/avatar_provider.dart';
import 'package:avatar_demo/bloc/pages/avatar_page_bloc.dart';
import 'package:avatar_demo/bloc/avatar_bloc.dart';
import 'package:avatar_demo/bloc/avatar_event.dart';
import 'package:avatar_demo/utils/app_fonts.dart';
import 'package:avatar_demo/core/di/service_locator.dart';
import 'package:avatar_demo/l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize dependency injection
  await setupServiceLocator();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Avatar Demo',
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en', ''),
      ],
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        fontFamily: AppFonts.italianPlateNo2Expanded,
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontFamily: AppFonts.italianPlateNo2Expanded),
          displayMedium: TextStyle(fontFamily: AppFonts.italianPlateNo2Expanded),
          displaySmall: TextStyle(fontFamily: AppFonts.italianPlateNo2Expanded),
          headlineLarge: TextStyle(fontFamily: AppFonts.italianPlateNo2Expanded),
          headlineMedium: TextStyle(fontFamily: AppFonts.italianPlateNo2Expanded),
          headlineSmall: TextStyle(fontFamily: AppFonts.italianPlateNo2Expanded),
          titleLarge: TextStyle(fontFamily: AppFonts.italianPlateNo2Expanded),
          titleMedium: TextStyle(fontFamily: AppFonts.italianPlateNo2Expanded),
          titleSmall: TextStyle(fontFamily: AppFonts.italianPlateNo2Expanded),
          bodyLarge: TextStyle(fontFamily: AppFonts.italianPlateNo2Expanded),
          bodyMedium: TextStyle(fontFamily: AppFonts.italianPlateNo2Expanded),
          bodySmall: TextStyle(fontFamily: AppFonts.italianPlateNo2Expanded),
          labelLarge: TextStyle(fontFamily: AppFonts.italianPlateNo2Expanded),
          labelMedium: TextStyle(fontFamily: AppFonts.italianPlateNo2Expanded),
          labelSmall: TextStyle(fontFamily: AppFonts.italianPlateNo2Expanded),
        ),
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Avatar Demo - Choose Implementation', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Get.to(() => const AvatarPageGetX());
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              ),
              child: const Text('GetX Implementation', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ChangeNotifierProvider(
                      create: (_) => AvatarProvider(),
                      child: const AvatarPageProvider(),
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              ),
              child: const Text('Provider Implementation', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BlocProvider(
                      create: (context) => getIt<AvatarBloc>()..add(const LoadAvatars()),
                      child: const AvatarPageBloc(),
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              ),
              child: const Text('BloC Implementation', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),),
            ),
          ],
        ),
      ),
    );
  }
}
