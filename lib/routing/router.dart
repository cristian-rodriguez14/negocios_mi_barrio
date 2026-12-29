import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

import '../data/repositories/auth_repository.dart';
import '../ui/auth/view_models/auth_form_view_model.dart';
import '../ui/auth/widgets/forgot_password_screen.dart';
import '../ui/auth/widgets/login_screen.dart';
import '../ui/auth/widgets/register_screen.dart';
import '../ui/businesses/view_models/business_form_view_model.dart';
import '../ui/businesses/view_models/businesses_view_model.dart';
import '../ui/businesses/widgets/business_form_screen.dart';
import '../ui/businesses/widgets/business_map_screen.dart';
import '../ui/businesses/widgets/map_position.dart';
import '../ui/home/widgets/app_shell.dart';
import '../ui/home/widgets/home_screen.dart';
import '../ui/profile/widgets/profile_screen.dart';
import 'routes.dart';

/// Rutas de la app. Sin sesión solo se puede entrar a las de [Routes.signedOut].
GoRouter createRouter(AuthRepository auth) => GoRouter(
  initialLocation: Routes.home,
  refreshListenable: auth,
  redirect: (context, state) {
    final isSignedOutRoute = Routes.signedOut.contains(state.matchedLocation);
    if (auth.isSignedIn) return isSignedOutRoute ? Routes.home : null;
    return isSignedOutRoute ? null : Routes.login;
  },
  routes: [
    _authRoute(Routes.login, const LoginScreen()),
    _authRoute(Routes.register, const RegisterScreen()),
    _authRoute(Routes.forgotPassword, const ForgotPasswordScreen()),
    GoRoute(
      path: Routes.addBusiness,
      builder: (context, state) => ChangeNotifierProvider(
        create: (context) => BusinessFormViewModel(context.read()),
        child: BusinessFormScreen(
          initialMapPosition: switch (state.extra) {
            final LatLng position => position,
            _ => initialMapPosition(const []),
          },
        ),
      ),
    ),
    StatefulShellRoute.indexedStack(
      // Vive dentro de la sesión: al cerrarla se cancela la lectura de datos.
      builder: (context, state, shell) => ChangeNotifierProvider(
        create: (context) => BusinessesViewModel(context.read()),
        child: AppShell(navigationShell: shell),
      ),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.home,
              builder: (context, state) => const HomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.map,
              builder: (context, state) => const BusinessMapScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [_authRoute(Routes.profile, const ProfileScreen())],
        ),
      ],
    ),
  ],
);

GoRoute _authRoute(String path, Widget screen) => GoRoute(
  path: path,
  builder: (context, state) => ChangeNotifierProvider(
    create: (context) => AuthFormViewModel(context.read()),
    child: screen,
  ),
);
