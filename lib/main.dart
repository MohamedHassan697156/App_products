import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:products/screen/auth/cubit/auth_cubit.dart';
import 'package:products/screen/auth/cubit/auth_state.dart';
import 'package:products/screen/auth/screen_login.dart';
import 'package:products/screen/home/cubit/home_cubit.dart';
import 'package:products/screen/home/screen_home.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
 // await Firebase.initializeApp();
  print("Firebase initialized successfully");
  await AwesomeNotifications().initialize(
    null,
    [
      NotificationChannel(
        channelKey: 'turtle_channel',
        channelName: 'Product Notifications',
        channelDescription: 'Notifications for product cart actions',
        defaultColor: Colors.teal,
        ledColor: Colors.white,
        importance: NotificationImportance.High,
      )
    ],
    debug: true,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
       // BlocProvider<AuthCubit>(create: (context) => AuthCubit(FirebaseAuth.instance)),
        BlocProvider<CartCubit>(create: (context) => CartCubit()),
        BlocProvider<HomeCubit>(create: (context) => HomeCubit()..fetchProducts()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(

          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: LoginScreen(),
      ),
    );
  }
}


// class AuthWrapper extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<AuthCubit, AuthState>(
//       builder: (context, state) {
//         if (state is AuthAuthenticated) {
//           return HomeScreen();
//         } else if (state is AuthUnauthenticated) {
//           return LoginScreen();
//         } else {
//           // Loading state
//           return Scaffold(
//             body: Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   CircularProgressIndicator(),
//                   SizedBox(height: 16),
//                   Text('جاري التحميل...'),
//                 ],
//               ),
//             ),
//           );
//         }
//       },
//     );
//   }
// }