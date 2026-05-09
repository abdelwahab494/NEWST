import 'package:newst/imports.dart';

final GetIt getIt = GetIt.instance;

Future<void> init() async {
  onboardingInjection();
  authInjection();
  newsInjection();
  profileInjection();
}
