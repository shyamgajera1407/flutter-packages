import 'package:firebase_auth/firebase_auth.dart';

/// Demo `firebase_auth` service simulating account creation and sign-in locally.
///
/// No live Firebase project is contacted unless [useLiveFirebase] is enabled
/// after calling `Firebase.initializeApp()`.
class FirebaseAuthDemoService {
  /// Creates a [FirebaseAuthDemoService].
  FirebaseAuthDemoService({this.useLiveFirebase = false});

  /// Whether to forward calls to [FirebaseAuth.instance].
  final bool useLiveFirebase;

  final Map<String, String> _demoAccounts = <String, String>{};

  /// Creates an account with [email] and [password] and returns the user email.
  Future<String> createAccount({
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim();
    if (normalizedEmail.isEmpty || password.length < 6) {
      throw ArgumentError('Enter a valid email and 6+ char password.');
    }

    if (useLiveFirebase) {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: normalizedEmail,
            password: password,
          );
      return credential.user?.email ?? normalizedEmail;
    }

    _demoAccounts[normalizedEmail] = password;
    return normalizedEmail;
  }

  /// Signs in with [email] and [password] and returns the authenticated email.
  Future<String> signIn({
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim();
    if (normalizedEmail.isEmpty || password.isEmpty) {
      throw ArgumentError('Email and password are required.');
    }

    if (useLiveFirebase) {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: normalizedEmail,
        password: password,
      );
      return credential.user?.email ?? normalizedEmail;
    }

    final savedPassword = _demoAccounts[normalizedEmail];
    if (savedPassword != null && savedPassword != password) {
      throw StateError('Invalid password for $normalizedEmail.');
    }
    _demoAccounts.putIfAbsent(normalizedEmail, () => password);
    return normalizedEmail;
  }

  /// Signs out the current user.
  Future<void> signOut() async {
    if (useLiveFirebase) {
      await FirebaseAuth.instance.signOut();
    }
  }
}
