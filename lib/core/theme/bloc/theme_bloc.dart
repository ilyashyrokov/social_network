import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:social_network/core/theme/bloc/theme_event.dart';
import 'package:social_network/core/theme/bloc/theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  ThemeBloc() : super(ThemeState(ThemeMode.system)) {
    on<ThemeChanged>((event, emit) {
      emit(ThemeState(event.themeMode));
    });

    on<ThemeToggled>((event, emit) {
      final currentMode = state.themeMode;
      if (currentMode == ThemeMode.dark) {
        emit(ThemeState(ThemeMode.light));
      } else {
        emit(ThemeState(ThemeMode.dark));
      }
    });
  }
}
