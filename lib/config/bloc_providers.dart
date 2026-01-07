import 'package:bloc_exercise/bloc/datar_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BlocProviders {
  static final providers = [BlocProvider(create: (context) => DatarBloc())];
}
