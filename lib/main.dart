//Packages
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app_rest_api/core/cubits/news_cubit/news_cubit.dart';
import 'package:news_app_rest_api/core/cubits/theme_cubit/theme_cubit.dart';
import 'package:news_app_rest_api/core/cubits/theme_cubit/theme_state.dart';
import 'package:news_app_rest_api/core/repos/home_repo.dart';
import 'package:news_app_rest_api/core/services/service_locator.dart';
import 'package:news_app_rest_api/core/services/shared_preferences_singleton.dart';
import 'package:news_app_rest_api/inner_screens/news_item_details_screen.dart';
import 'package:news_app_rest_api/core/providers/news_provider.dart';
// import 'package:provider/provider.dart';

//Screens
import 'core/providers/bookmarks_provider.dart';
import 'screens/home_screen.dart';

//Consts
import 'core/consts/theme_data.dart';

//Providers
import 'core/providers/theme_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Bloc.observer = CustomBlocObserver();
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  setupServiceLocator();
  // setupLocator();
  await Prefs.init();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]).then((_) => runApp(const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<NewsCubit>(
          create: (context) => NewsCubit(getIt.get<HomeRepo>()),
        ),
        BlocProvider<ThemeCubit>(create: (_) => ThemeCubit()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, state) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: state is LightThemeState
                ? MyThemeData.lightTheme
                : MyThemeData.darkTheme,
            home: HomeScreen(),
            // initialRoute: FetchScreen.routeName,
            // onGenerateRoute: onGenerateRoute,
          );
        },
      ),
    );
  }
}
