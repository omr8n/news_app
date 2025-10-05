import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news_app_rest_api/core/cubits/theme_cubit/theme_cubit.dart';
import 'package:news_app_rest_api/core/cubits/theme_cubit/theme_state.dart';
import 'package:news_app_rest_api/inner_screens/bookmarks_screen.dart';
import 'package:news_app_rest_api/screens/home_screen.dart';
import 'package:page_transition/page_transition.dart';
// import 'package:provider/provider.dart';

import '../core/providers/theme_provider.dart';
import 'vertical_spacing.dart';

class DrawerWidget extends StatefulWidget {
  const DrawerWidget({super.key});

  @override
  State<DrawerWidget> createState() => _DrawerWidgetState();
}

class _DrawerWidgetState extends State<DrawerWidget> {
  @override
  Widget build(BuildContext context) {
    // final themeProvider = Provider.of<ThemeProvider>(context);

    return Drawer(
      child: Material(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Theme.of(context).primaryColor),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Image.asset(
                      'assets/images/newspaper.png',
                      height: 60,
                      width: 60,
                    ),
                  ),
                  const VerticalSpacing(20),
                  Flexible(
                    child: Text(
                      'News app',
                      style: GoogleFonts.lobster(
                        textStyle: const TextStyle(
                          fontSize: 20,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const VerticalSpacing(20),
            ListTilesWidget(
              label: "Home",
              icon: IconlyBold.home,
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  PageTransition(
                    type: PageTransitionType.rightToLeft,
                    child: const HomeScreen(),
                    inheritTheme: true,
                    ctx: context,
                  ),
                );
              },
            ),
            ListTilesWidget(
              label: "Bookmark",
              icon: IconlyBold.bookmark,
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  PageTransition(
                    type: PageTransitionType.rightToLeft,
                    child: const BookmarkScreen(),
                    inheritTheme: true,
                    ctx: context,
                  ),
                );
              },
            ),
            const Divider(thickness: 5),
            BlocBuilder<ThemeCubit, ThemeState>(
              builder: (context, state) {
                final isDark = state is DarkThemeState;
                return SwitchListTile(
                  secondary: Icon(
                    isDark
                        ? Icons.dark_mode_outlined
                        : Icons.light_mode_outlined,
                  ),
                  // secondary: Image.asset(Assets.imagesProfileTheme),
                  title: Text(isDark ? "Dark mode" : "Light mode"),
                  value: isDark,
                  onChanged: (value) {
                    context.read<ThemeCubit>().toggleTheme();
                  },
                );
              },
            ),
            // SwitchListTile(
            //   title: Text(
            //     themeProvider.getDarkTheme ? 'Dark' : 'Light',
            //     style: const TextStyle(fontSize: 20),
            //   ),
            //   secondary: Icon(
            //     themeProvider.getDarkTheme ? Icons.dark_mode : Icons.light_mode,
            //     color: Theme.of(context).colorScheme.secondary,
            //   ),
            //   value: themeProvider.getDarkTheme,
            //   onChanged: (bool value) {
            //     setState(() {
            //       themeProvider.setDarkTheme = value;
            //     });
            //   },
            // ),
          ],
        ),
      ),
    );
  }
}

class ListTilesWidget extends StatelessWidget {
  const ListTilesWidget({
    super.key,
    required this.label,
    required this.onTap,
    required this.icon,
  });
  final String label;
  final void Function()? onTap;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).colorScheme.secondary),
      title: Text(label, style: const TextStyle(fontSize: 20)),
      onTap: onTap,
    );
  }
}
