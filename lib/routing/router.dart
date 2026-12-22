import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../data/repositories/auth_repository.dart';
import '../ui/auth/view_models/auth_form_view_model.dart';
import '../ui/auth/widgets/forgot_password_screen.dart';
import '../ui/auth/widgets/login_screen.dart';
import '../ui/auth/widgets/register_screen.dart';
import '../ui/businesses/view_models/businesses_view_model.dart';
import '../ui/businesses/widgets/business_list_screen.dart';
import '../ui/businesses/widgets/business_map_screen.dart';
import '../ui/home/widgets/home_shell.dart';
import 'routes.dart';

/// Rutas de la app. Sin sesión solo se puede entrar a las de [Routes.signedOut].
GoRouter createRouter(AuthRepository auth) => GoRouter(
  initialLocation: Routes.map,
  refreshListenable: auth,
  redirect: (context, state) {
    final isSignedOutRoute = Routes.signedOut.contains(state.matchedLocation);
    if (auth.isSignedIn) return isSignedOutRoute ? Routes.map : null;
    return isSignedOutRoute ? null : Routes.login;
  },
  routes: [
    _authRoute(Routes.login, const LoginScreen()),
    _authRoute(Routes.register, const RegisterScreen()),
    _authRoute(Routes.forgotPassword, const ForgotPasswordScreen()),
    StatefulShellRoute.indexedStack(
      // Vive dentro de la sesión: al cerrarla se cancela la lectura de datos.
      builder: (context, state, shell) => ChangeNotifierProvider(
        create: (context) => BusinessesViewModel(context.read()),
        child: HomeShell(navigationShell: shell),
      ),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.map,
              builder: (context, state) => const BusinessMapScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.list,
              builder: (context, state) => const BusinessListScreen(),
            ),
          ],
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
