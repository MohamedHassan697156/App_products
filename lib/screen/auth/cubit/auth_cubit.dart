// // auth_cubit.dart
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'auth_state.dart';
//
// class AuthCubit extends Cubit<AuthState> {
//   final FirebaseAuth _firebaseAuth;
//
//   AuthCubit(this._firebaseAuth) : super(AuthInitial()) {
//     // مراقبة تغييرات حالة المصادقة
//     _firebaseAuth.authStateChanges().listen((User? user) {
//       if (user != null) {
//         emit(AuthAuthenticated(uid: user.uid, email: user.email ?? ''));
//       } else {
//         emit(AuthUnauthenticated());
//       }
//     });
//   }
//
//   // تسجيل الدخول
//   Future<void> signIn(String email, String password) async {
//     try {
//       emit(AuthLoading());
//       await _firebaseAuth.signInWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//       // لا نحتاج emit هنا لأن authStateChanges سيتولى الأمر
//     } catch (e) {
//       emit(AuthError(_getErrorMessage(e)));
//     }
//   }
//
//   // تسجيل حساب جديد
//   Future<void> signUp(String email, String password) async {
//     try {
//       emit(AuthLoading());
//       await _firebaseAuth.createUserWithEmailAndPassword(
//         email: email,
//         password: password,
//       );
//       // لا نحتاج emit هنا لأن authStateChanges سيتولى الأمر
//     } catch (e) {
//       emit(AuthError(_getErrorMessage(e)));
//     }
//   }
//
//   // تسجيل الخروج
//   Future<void> signOut() async {
//     try {
//       emit(AuthLoading());
//       await _firebaseAuth.signOut();
//       // لا نحتاج emit هنا لأن authStateChanges سيتولى الأمر
//     } catch (e) {
//       emit(AuthError(_getErrorMessage(e)));
//     }
//   }
//
//   // معالجة رسائل الخطأ
//   String _getErrorMessage(dynamic error) {
//     if (error is FirebaseAuthException) {
//       switch (error.code) {
//         case 'user-not-found':
//           return 'لا يوجد مستخدم بهذا البريد الإلكتروني';
//         case 'wrong-password':
//           return 'كلمة المرور غير صحيحة';
//         case 'email-already-in-use':
//           return 'هذا البريد الإلكتروني مستخدم بالفعل';
//         case 'weak-password':
//           return 'كلمة المرور ضعيفة جداً';
//         case 'invalid-email':
//           return 'البريد الإلكتروني غير صحيح';
//         case 'user-disabled':
//           return 'تم تعطيل هذا الحساب';
//         case 'too-many-requests':
//           return 'تم تجاوز عدد المحاولات المسموح. حاول مرة أخرى لاحقاً';
//         default:
//           return error.message ?? 'حدث خطأ غير متوقع';
//       }
//     }
//     return 'حدث خطأ غير متوقع';
//   }
// }