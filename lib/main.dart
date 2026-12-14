import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hmis/business/configuration_cubit.dart';
import 'package:hmis/domain/repositories/app_settings_store.dart';
import 'package:hmis/domain/repositories/patients_repository.dart';
import 'package:hmis/utils/dependencies_scope.dart';
import 'package:hmis/ui/home/home_screen.dart';
import 'package:hmis/ui/shared/theme/hmis_theme.dart';
import 'package:hmis/ui/shared/liquid/liquid.dart';
import 'package:shared_database/shared_database.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedDatabase.open();
  await SharedDatabase.ensureCollection(PatientsRepository.collectionName);
  await SharedDatabase.ensureCollection(AppSettingsStore.collectionName);
  runApp(
    const DependenciesScope(
      child: Application(),
    ),
  );
}

class Application extends StatelessWidget {
  const Application({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ConfigurationCubit, ConfigurationState>(
      builder: (context, config) {
        return MaterialApp(
          title: 'HMIS',
          home: const HomeScreen(),
          debugShowCheckedModeBanner: false,
          theme: HmisTheme.light(),
          darkTheme: HmisTheme.dark(),
          themeMode: config.themeMode,
          builder: (context, child) => LiquidCanvas(child: child!),
        );
      },
    );
  }
}