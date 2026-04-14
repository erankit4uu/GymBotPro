import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gym_bot/features/history/presentation/bloc/history_bloc.dart';
import 'core/di/injector_container.dart' as di;
import 'core/routes/app_route.dart';
import 'core/theme/app_colors.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/home/presentation/pages/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await di.init();
  runApp(const GymBotPro());
}

class GymBotPro extends StatelessWidget {
  const GymBotPro({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Global AuthBloc to handle login/register state across the app
        BlocProvider(create: (_) => di.sl<AuthBloc>()),
        BlocProvider(create: (_)=>di.sl<HistoryBloc>())
      ],
      child: MaterialApp.router(
        title: 'GymBot Pro',
        debugShowCheckedModeBanner: false,
        theme: gymBotTheme, // Using the minty palette we created earlier
        routerConfig: AppRouter.router,
      ),

    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () => di.sl<FirebaseAuth>().signInAnonymously(),
          child: const Text("Enter GymBot Pro (Demo Auth)"),
        ),
      ),
    );
  }
}