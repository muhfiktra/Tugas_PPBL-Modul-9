import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'helpers/hive_helper.dart';
import 'helpers/pengaturan_helper.dart';
import 'cubit/sensor_cubit.dart';
import 'cubit/theme_cubit.dart';
import 'theme/app_theme.dart';
import 'pages/halaman_dashboard.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveHelper.instance.init();
  await PengaturanHelper.instance.init();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => SensorCubit()),
        BlocProvider(create: (_) => ThemeCubit()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (_, mode) => MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Peringatan Dini',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: mode,
          home: const HalamanDashboard(),
        ),
      ),
    ),
  );
}
