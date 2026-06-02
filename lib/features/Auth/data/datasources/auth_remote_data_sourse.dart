import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> signUp({
    required String name,
    required String email,
    required String password,
  });
  Future<UserModel> login({required String email, required String password});
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth auth = FirebaseAuth.instance;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;

      if (user == null) {
        throw ServerException('User not found');
      }

      return UserModel.fromFirebase(user);
    } on FirebaseAuthException catch (e) {
      throw ServerException(_mapFirebaseError(e));
    } catch (_) {
      throw ServerException('Something went wrong');
    }
  }

  String _mapFirebaseError(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No account found with this email';

      case 'wrong-password':
        return 'Invalid password';

      case 'invalid-email':
        return 'Invalid email format';

      case 'too-many-requests':
        return 'Too many attempts. Try again later';

      default:
        return e.message ?? 'Authentication failed';
    }
  }

  @override
  Future<UserModel> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;

      if (user == null) {
        throw ServerException('User creation failed');
      }

      await firestore.collection('users').doc(user.uid).set({
        'id': user.uid,
        'name': name,
        'email': email,
      });

      return UserModel(id: user.uid, name: name, email: email);
    } on FirebaseAuthException catch (e) {
      throw ServerException(FirebaseErrorMapper.map(e));
    }
  }
}

class FirebaseErrorMapper {
  static String map(FirebaseAuthException e) {
    switch (e.code) {
      case 'email-already-in-use':
        return 'Email already exists';

      case 'invalid-email':
        return 'Invalid email';

      case 'weak-password':
        return 'Password is too weak';

      case 'network-request-failed':
        return 'No internet connection';

      default:
        return e.message ?? 'Something went wrong';
    }
  }
}
