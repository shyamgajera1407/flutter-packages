import 'package:flutter_bloc/flutter_bloc.dart';

import '../auth/firebase_auth_demo_service.dart';
import '../firestore/firestore_demo_service.dart';
import 'firebase_demo_state.dart';

/// Cubit coordinating demo `firebase_auth` and `cloud_firestore` actions.
class FirebaseDemoCubit extends Cubit<FirebaseDemoState> {
  /// Creates a [FirebaseDemoCubit].
  FirebaseDemoCubit({
    FirebaseAuthDemoService? authService,
    FirestoreDemoService? firestoreService,
  }) : _authService = authService ?? FirebaseAuthDemoService(),
       _firestoreService = firestoreService ?? FirestoreDemoService(),
       super(const FirebaseDemoState());

  final FirebaseAuthDemoService _authService;
  final FirestoreDemoService _firestoreService;

  /// Creates a demo account and signs in as [email].
  Future<void> createAccount({
    required String email,
    required String password,
  }) async {
    emit(state.copyWith(isBusy: true));
    try {
      final signedInEmail = await _authService.createAccount(
        email: email,
        password: password,
      );
      emit(
        state.copyWith(
          isBusy: false,
          userEmail: signedInEmail,
          statusMessage: 'Account created: $signedInEmail (demo)',
        ),
      );
    } catch (error) {
      emit(state.copyWith(isBusy: false, statusMessage: '$error'));
    }
  }

  /// Signs in to a demo account with [email] and [password].
  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(state.copyWith(isBusy: true));
    try {
      final signedInEmail = await _authService.signIn(
        email: email,
        password: password,
      );
      emit(
        state.copyWith(
          isBusy: false,
          userEmail: signedInEmail,
          statusMessage: 'Logged in: $signedInEmail (demo)',
        ),
      );
    } catch (error) {
      emit(state.copyWith(isBusy: false, statusMessage: '$error'));
    }
  }

  /// Signs out the current demo user.
  Future<void> logout() async {
    await _authService.signOut();
    emit(
      state.copyWith(
        clearUser: true,
        statusMessage: 'Logged out (demo)',
      ),
    );
  }

  /// Adds a demo document to Firestore and updates [FirebaseDemoState.items].
  Future<void> addData({
    required String title,
    required String note,
  }) async {
    emit(state.copyWith(isBusy: true));
    try {
      final updatedItems = await _firestoreService.addData(
        title: title,
        note: note,
      );
      emit(
        state.copyWith(
          isBusy: false,
          items: updatedItems,
          statusMessage: 'Added "$title" to Firestore (demo)',
        ),
      );
    } catch (error) {
      emit(state.copyWith(isBusy: false, statusMessage: '$error'));
    }
  }
}
