import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/sensor_cubit.dart';

class StatusSiaga extends StatelessWidget implements PreferredSizeWidget {
  const StatusSiaga({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(42);

  @override
  Widget build(BuildContext context) {
    final status = context.select((SensorCubit cubit) => cubit.state.status);
    final warna = switch (status) {
      'Aman' => Colors.green.shade800,
      'Waspada' => Colors.orange.shade900,
      'Siaga' => Colors.red.shade800,
      _ => Colors.blueGrey.shade800,
    };
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: warna,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          child: Text(
            'Status simulasi: $status',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
