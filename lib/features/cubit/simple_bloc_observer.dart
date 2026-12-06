import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';

/// Logs every state change of every Bloc/Cubit. Wired in debug mode only.
class SimpleBlocObserver extends BlocObserver {
  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    log(
      '${change.currentState} → ${change.nextState}',
      name: '${bloc.runtimeType}',
    );
  }
}
