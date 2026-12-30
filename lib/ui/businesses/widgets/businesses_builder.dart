import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../domain/models/business.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../core/widgets/error_view.dart';
import '../view_models/businesses_view_model.dart';

/// Resuelve los estados de carga y error, y delega en [builder] el contenido.
class BusinessesBuilder extends StatelessWidget {
  const BusinessesBuilder({
    super.key,
    this.includeInactive = false,
    required this.builder,
  });

  /// Si también entrega los negocios eliminados.
  final bool includeInactive;

  final Widget Function(BuildContext context, List<Business> businesses)
  builder;

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<BusinessesViewModel>();
    final l10n = AppLocalizations.of(context);

    if (viewModel.hasError) {
      return ErrorView(
        message: l10n.loadError,
        retryLabel: l10n.retry,
        onRetry: viewModel.retry,
      );
    }
    return switch (includeInactive
        ? viewModel.allBusinesses
        : viewModel.businesses) {
      null => const Center(child: CircularProgressIndicator()),
      final businesses => builder(context, businesses),
    };
  }
}
