import 'dart:developer' as developer;

import 'package:flutter_bloc/flutter_bloc.dart';

/// Global [BlocObserver] that logs Cubit changes and BLoC transitions.
class AppBlocObserver extends BlocObserver {
  /// Creates an [AppBlocObserver].
  const AppBlocObserver();

  @override
  void onCreate(BlocBase<dynamic> bloc) {
    super.onCreate(bloc);
    developer.log('Created ${bloc.runtimeType}', name: 'BLOC');
  }

  @override
  void onEvent(Bloc<dynamic, dynamic> bloc, Object? event) {
    super.onEvent(bloc, event);
    developer.log('${bloc.runtimeType} event: $event', name: 'BLOC');
  }

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    developer.log(
      '${bloc.runtimeType} change: ${change.currentState} -> ${change.nextState}',
      name: 'BLOC',
    );
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    developer.log(
      'Error in ${bloc.runtimeType}',
      name: 'BLOC',
      error: error,
      stackTrace: stackTrace,
    );
    super.onError(bloc, error, stackTrace);
  }

  @override
  void onClose(BlocBase<dynamic> bloc) {
    developer.log('Closed ${bloc.runtimeType}', name: 'BLOC');
    super.onClose(bloc);
  }
}
