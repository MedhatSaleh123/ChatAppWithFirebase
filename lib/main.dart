import 'package:fire_chat_app/core/utils/theme/theme.dart';
import 'package:fire_chat_app/dependency_injection.dart';
import 'package:fire_chat_app/features/Auth/presentation/cubit/auth_cubit.dart';
import 'package:fire_chat_app/features/home/presentation/screens/entery_page.dart';
import 'package:fire_chat_app/features/message/presentation/cubit/message_cubit.dart';
import 'package:fire_chat_app/features/splash/presentation/screens/splash_screen.dart';
import 'package:fire_chat_app/firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => sl<LoginCubit>()),
            BlocProvider(create: (_) => sl<SignUpCubit>()),
            BlocProvider(create: (_) => sl<MessageCubit>()),
          ],
          child: MaterialApp(
            theme: AppTheme.lightTheme,
            debugShowCheckedModeBanner: false,
            home: SplashScreen(),
            // home: StreamBuilder(
            //   stream: FirebaseAuth.instance.authStateChanges(),
            //   builder: (context, snapshot) {
            //     if (snapshot.connectionState == ConnectionState.waiting) {
            //       return const Center(child: CircularProgressIndicator());
            //     }
            //     if (snapshot.data != null) {
            //       return const EnteryPage();
            //     }
            //     return const SplashScreen();
            //   },
            // ),
          ),
        );
      },
    );
  }
}
