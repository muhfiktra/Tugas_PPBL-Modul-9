import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../helpers/pengaturan_helper.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit({bool gelap = false})
    : super(gelap ? ThemeMode.dark : ThemeMode.light);

  Future<void> toggle() => simpanTema(state != ThemeMode.dark);

  Future<void> simpanTema(bool aktif) async {
    await PengaturanHelper.simpanTemaGelap(aktif);
    terapkanTema(aktif);
  }

  void terapkanTema(bool aktif) {
    if (!isClosed) emit(aktif ? ThemeMode.dark : ThemeMode.light);
  }
}
