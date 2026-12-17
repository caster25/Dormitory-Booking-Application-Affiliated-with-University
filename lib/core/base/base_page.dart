import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:flutter/foundation.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

abstract class BasePage<VM extends BaseViewModel> extends StatefulWidget {
  const BasePage({super.key});

  VM createViewModel(BuildContext context);

  Widget buildContent(BuildContext context, VM vm);

  void onReady(BuildContext context, VM vm) {}

  @override
  @nonVirtual
  State<BasePage<VM>> createState() => _BasePageState<VM>();
}

class _BasePageState<VM extends BaseViewModel> extends State<BasePage<VM>> {
  late final VM _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = widget.createViewModel(context);
    _viewModel.init();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.onReady(context, _viewModel);
    });
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<VM>.value(
      value: _viewModel,
      child: Consumer<VM>(
        builder: (context, vm, _) => widget.buildContent(context, vm),
      ),
    );
  }
}

class ViewStateBuilder extends StatelessWidget {
  const ViewStateBuilder({
    super.key,
    required this.viewModel,
    required this.builder,
    this.loading,
    this.errorBuilder,
  });

  final BaseViewModel viewModel;
  final WidgetBuilder builder;
  final Widget? loading;
  final Widget Function(BuildContext context, Object error)? errorBuilder;

  @override
  Widget build(BuildContext context) {
    if (viewModel.isLoading) {
      return loading ?? const Center(child: CircularProgressIndicator());
    }
    final error = viewModel.error;
    if (error != null) {
      return errorBuilder?.call(context, error) ??
          Center(child: Text(context.l10n.commonErrorWithDetail(error)));
    }
    return builder(context);
  }
}
