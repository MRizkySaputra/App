import 'package:app_abs/services/firestore_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseAuthService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static User? get currentUser => _auth.currentUser;
  static Stream<User?> get authStateChanges=> _auth.authStateChanges();

  static Future<AuthResult> signUpWithEmailAndPassword({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email, 
        password: password
      );

      await result.user?.updateDisplayName(name);
      await result.user?.reload();

      if(result.user != null) {
        final firestoreSuccess = await FirestoreService.createUserDocument(
          uid: result.user!.uid, 
          email: email, 
          name: name
        );
        if(firestoreSuccess) {
          print('Warning: Gagal membuat dokumen user di Firestore');
        }
      }

      return AuthResult(
        success: true,
        user: result.user,
        message: 'Akun berhasil dibuat'
      );

    } on FirebaseAuthException catch (e){
      return AuthResult(
        success: false,
        message: _getErrorMessage(e.code),
      );

    } catch (e) {
      return AuthResult(
        success: false,
        message: 'An unexpected error occured. Please try again.'
      );
    }
  }

  static Future<AuthResult> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email, password: password
      );
      return AuthResult(
        success: true,
        user: result.user,
        message: 'Login Behasil'
      );
    } on FirebaseAuthException catch(e){
      return AuthResult(success: false, message: _getErrorMessage(e.code));
    } catch (e){
      return AuthResult(success: false, message: 'An unexpected error');
    }
  }

  static Future<AuthResult> sendPasswordResetEmail({
    required String email,
  }) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
      return AuthResult(success: true, message: 'Reset password berasil dikirim');
    } on FirebaseAuthException catch (e) {
      return AuthResult(success: false, message: _getErrorMessage(e.code));
    } catch (e) {
      return AuthResult(success: false, message: 'An unexpected. Please try again');
    }
  }

  static Future<AuthResult> signOut() async {
    try {
      await _auth.signOut();
      return AuthResult(success: true, message: 'Keluar berhasil'); 
    } catch (e) {
      return AuthResult(success: false, message: 'Failed to sign out. Please try again');
    }
  }

  static bool get isSignedIn => _auth.currentUser != null;
  static String? get userEmail => _auth.currentUser?.email;  
  static String? get userDisplayName => _auth.currentUser?.displayName;  
  static String? get userId => _auth.currentUser?.uid;  
  
  static String _getErrorMessage(String errorCode) {
    switch (errorCode) {
      case 'user tidak ditemukan':
        return 'Tidak ada user dengan alamat email ini.';
      case 'password salah':
        return 'Password salah. Cobalagi';
      case 'email ini sudah digunakan':
        return 'Akun sudah tersedia dengan alamat email ini.';
      case 'password terlalu mudah':
        return 'Password terlalu mudah. Tolong gunakan password yang kuat.';
      case 'email salah':
        return 'Tolong gunakan alamat email yang benar.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'too-many-requests':
        return 'Too many failed attempts. Please try again later.';
      case 'operation-not-allowed':
        return 'Email/password accounts are not enabled.';
      case 'invalid-credential':
        return 'Invalid email or password. Please check your credentials.';
      default:
        return 'An error occurred. Please try again.';
    }
  }
}

class AuthResult {
  final bool success;
  final User? user;
  final String message;

  AuthResult ({
    required this.success,
    this.user,
    required this.message
  });
}