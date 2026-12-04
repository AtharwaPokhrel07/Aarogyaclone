import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/firebase_options.dart';
import 'package:aarogya/repository/user_repo.dart';
import 'package:aarogya/repository/user_repo_impl.dart';
import 'package:aarogya/view/authentication/login_screen.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';
import 'package:aarogya/viewmodel/user_view_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AppStateViewModel>(
          create: (_) => AppStateViewModel(),
        ),
        Provider<UserRepo>(
          create: (_) => UserRepoImpl(),
        ),
        ChangeNotifierProvider<UserViewModel>(
          create: (context) => UserViewModel(repo: context.read<UserRepo>()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Aarogya',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF30B8AD),
          ),
          useMaterial3: true,
        ),
        home: const LoginPage(),
      ),
    );
  }
}
