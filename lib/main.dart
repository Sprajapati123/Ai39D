import 'package:ai39d/card_screen.dart';
import 'package:ai39d/dashboard_screen.dart';
import 'package:ai39d/firebase_options.dart';
import 'package:ai39d/login_screen.dart';
import 'package:ai39d/profile_screen.dart';
import 'package:ai39d/repo/user_repo.dart';
import 'package:ai39d/repo/user_repo_impl.dart';
import 'package:ai39d/viewmodel/user_view_model.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<UserRepo>(create: (_) => UserRepoImpl()),

        ChangeNotifierProvider<UserViewModel>(
          create: (context) =>
              UserViewModel(userRepo: context.read<UserRepo>()),
        ),

      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          appBarTheme: AppBarThemeData(backgroundColor: Colors.white),
        ),
        home: LoginScreen(),
      ),
    );
  }
}
