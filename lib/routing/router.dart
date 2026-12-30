import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

import '../data/repositories/auth_repository.dart';
import '../data/repositories/user_repository.dart';
import '../domain/models/business.dart';
import '../ui/account/widgets/account_status_screen.dart';
import '../ui/admin/widgets/admin_screen.dart';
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

/// Rutas de la app. Sin sesión solo se puede entrar a las de
/// [Routes.signedOut], y las de [Routes.adminOnly] dependen del rol.
GoRouter createRouter(AuthRepository auth, UserRepository users) => GoRouter(
  initialLocation: Routes.home,
  refreshListenable: Listenable.merge([auth, users]),
  redirect: (context, state) {
    final route = state.matchedLocation;
    final isSignedOutRoute = Routes.signedOut.contains(route);
    if (!auth.isSignedIn) return isSignedOutRoute ? null : Routes.login;

    final account = users.current;
    if (account == null || !account.isActive) return Routes.accountStatus;
    if (isSignedOutRoute || route == Routes.accountStatus) return Routes.home;
    return Routes.adminOnly.contains(route) && !account.canManageBusinesses
        ? Routes.home
        : null;
  },
  routes: [
    _authRoute(Routes.login, const LoginScreen()),
    _authRoute(Routes.register, const RegisterScreen()),
    _authRoute(Routes.forgotPassword, const ForgotPasswordScreen()),
    GoRoute(
      path: Routes.accountStatus,
      builder: (context, state) => const AccountStatusScreen(),
    ),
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
    GoRoute(
      path: Routes.editBusiness,
      redirect: (context, state) =>
          state.extra is Business ? null : Routes.admin,
      builder: (context, state) {
        final business = state.extra! as Business;
        return ChangeNotifierProvider(
          create: (context) =>
              BusinessFormViewModel(context.read(), editing: business),
          child: BusinessFormScreen(initialMapPosition: business.position),
        );
      },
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
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.admin,
              builder: (context, state) => const AdminScreen(),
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
