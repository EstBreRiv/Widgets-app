import 'package:go_router/go_router.dart';
import 'package:widgets_app/presentation/screens/screens.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(path: '/',
    name: HomeScreen.name,
    builder: (context, state) => HomeScreen(),
    ),

    GoRoute(path: '/buttons',
    name: ButtonsScreen.name,
    builder: (context, state) => ButtonsScreen(),
    ),

    GoRoute(path: '/cards',
    name: CardsScreens.name,
    builder: (context, state) => CardsScreens(),
    ),

    GoRoute(path: '/progress',
    name: ProgressScreen.name,
    builder: (context, state) => ProgressScreen(),
    ),

    GoRoute(path: '/snackbar',
    name: SnackbarScreen.name,
    builder: (context, state) => SnackbarScreen(),
    ),


    GoRoute(path: '/animated',
    name: AnimatedScreen.name,
    builder: (context, state) => AnimatedScreen(),
    ),

    GoRoute(path: '/uicontrol',
    name: UiControlsScreen.name,
    builder: (context, state) => UiControlsScreen(),
    ),

    GoRoute(path: '/tutorial',
    name: AppTutorialScreen.name,
    builder: (context, state) => AppTutorialScreen(),
    ),

  ]
);