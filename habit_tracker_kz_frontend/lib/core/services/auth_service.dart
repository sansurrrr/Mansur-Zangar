import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Регистрация с сохранением данных пользователя
  Future<User?> signUp(String email, String password, {String? name}) async {
    try {
      print('Начало регистрации для: $email');
      
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      print('Пользователь создан: ${credential.user?.uid}');
      
      // Сохраняем данные пользователя в Firestore
      if (credential.user != null) {
        try {
          await _firestore.collection('users').doc(credential.user!.uid).set({
            'email': email,
            'name': name ?? email.split('@').first,
            'createdAt': FieldValue.serverTimestamp(),
            'updatedAt': FieldValue.serverTimestamp(),
          });
          print('Данные пользователя сохранены в Firestore');
        } catch (firestoreError) {
          print('Ошибка сохранения в Firestore: $firestoreError');
          // Продолжаем, даже если Firestore не сработал
        }
      }
      
      return credential.user;
    } on FirebaseAuthException catch (e) {
      print('FirebaseAuthException: ${e.code} - ${e.message}');
      throw Exception(_handleAuthError(e));
    } catch (e) {
      print('Общая ошибка регистрации: $e');
      throw Exception('Произошла ошибка при регистрации: ${e.toString()}');
    }
  }

  // Вход
  Future<User?> signIn(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthError(e);
    } catch (e) {
      throw Exception('Произошла ошибка при входе');
    }
  }

  // Выход
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // Текущий пользователь
  User? get currentUser => _auth.currentUser;

  // Поток состояния аутентификации
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Обработка ошибок аутентификации
  String _handleAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'email-already-in-use':
        return 'Этот email уже зарегистрирован';
      case 'invalid-email':
        return 'Некорректный формат email';
      case 'operation-not-allowed':
        return 'Этот метод входа отключен';
      case 'weak-password':
        return 'Слишком слабый пароль (минимум 6 символов)';
      case 'user-disabled':
        return 'Аккаунт отключен';
      case 'user-not-found':
        return 'Пользователь не найден';
      case 'wrong-password':
        return 'Неверный пароль';
      case 'invalid-credential':
        return 'Неверный email или пароль';
      default:
        return 'Произошла ошибка: ${e.message}';
    }
  }
}
