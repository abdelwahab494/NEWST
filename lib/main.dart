import 'package:newst/imports.dart';
import 'package:newst/core/di/injection_container.dart' as ic;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  debugPrint("1- Flutter Initialized");
  await PrefHelper.init();
  await HiveHelper.init();
  debugPrint("2- Hive Initialized");
  await ic.init();
  await ic.getIt.allReady();
  debugPrint("3- GetIt Initialized");

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => ProfileController()..loadProfileInfo(),
        ),
      ],
      child: MyApp(),
    ),
  );
  debugPrint("4- App Started");
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 830),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: lightTheme,
          home: SplashPage(),
        );
      },
    );
  }
}
