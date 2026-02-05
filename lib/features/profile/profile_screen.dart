import 'package:newst/imports.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FilledButton(
          onPressed: () async {
            await AuthHelper.removeLoginBool();
            if (!context.mounted) return;
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (c) => LoginScreen()),
            );
          },
          child: Text("Logout"),
        ),
      ),
    );
  }
}
