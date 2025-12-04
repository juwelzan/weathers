import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weathers/app/controller/search_controller/bloc/search_bloc.dart';
import 'package:weathers/app/controller/splash_conntroller/bloc/splash_bloc.dart';
import 'package:weathers/app/routes/routes..dart';
import 'package:weathers/app/theme/thimes.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => SplashBloc()..add(SplashStart())),
        BlocProvider(create: (context) => SearchBloc()),
      ],
      child: MaterialApp.router(
        theme: theme,
        debugShowCheckedModeBanner: false,
        routerConfig: appRouter,
      ),
    );
  }
}
