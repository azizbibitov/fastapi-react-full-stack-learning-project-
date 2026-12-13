import 'package:flutter/material.dart';

import '../../app_services.dart';
import '../../domain/models.dart';
import '../../l10n/failure_text.dart';
import '../../l10n/l10n.dart';
import '../../ui/components/app_snack_bar.dart';
import 'state/drivers_controller.dart';
import 'state/drivers_state.dart';

/// The list of drivers: add, switch status, delete.
class DriversScreen extends StatefulWidget {
  const DriversScreen({super.key});

  @override
  State<DriversScreen> createState() => _DriversScreenState();
}

class _DriversScreenState extends State<DriversScreen> {
  DriversController? _controller;

  DriversController get _drivers => _controller!;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller == null) {
      final services = AppServicesScope.of(context);
      _controller = DriversController(services.drivers);
      _controller!.load();
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _showAddDialog() async {
    final l10n = context.l10n;
    final name = TextEditingController();
    final phone = TextEditingController();
    final added = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.driverAddTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: name,
              decoration: InputDecoration(labelText: l10n.driverNameLabel),
            ),
            TextField(
              controller: phone,
              decoration: InputDecoration(labelText: l10n.driverPhoneLabel),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.actionCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.actionAdd),
          ),
        ],
      ),
    );
    if (added == true &&
        name.text.trim().isNotEmpty &&
        phone.text.trim().isNotEmpty) {
      await _act(() => _drivers.add(name.text, phone.text));
    }
  }

  /// Runs a change, then shows its failure, if any.
  Future<void> _act(Future<void> Function() action) async {
    await action();
    if (!mounted) return;

    final failure = _drivers.submission.failure;
    if (failure != null) {
      AppSnackbarManager.showFailure(context, failure);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.driversTitle)),
    floatingActionButton: FloatingActionButton(
      onPressed: _showAddDialog,
      child: const Icon(Icons.add),
    ),
    body: ListenableBuilder(
      listenable: _drivers,
      builder: (context, _) => switch (_drivers.state) {
        DriversLoading() => const Center(child: CircularProgressIndicator()),
        DriversFailed(:final failure) => Center(
          child: Text(failure.text(context.l10n)),
        ),
        DriversLoaded(isEmpty: true) => Center(
          child: Text(context.l10n.driversEmptyMessage),
        ),
        DriversLoaded(:final drivers) => RefreshIndicator(
          onRefresh: _drivers.load,
          child: ListView(
            children: [
              for (final driver in drivers)
                ListTile(
                  title: Text(driver.name),
                  subtitle: Text(driver.phone),
                  leading: Switch(
                    value: driver.status == DriverStatus.active,
                    onChanged: (_) => _act(() => _drivers.toggle(driver)),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => _act(() => _drivers.remove(driver)),
                  ),
                ),
            ],
          ),
        ),
      },
    ),
  );
}
