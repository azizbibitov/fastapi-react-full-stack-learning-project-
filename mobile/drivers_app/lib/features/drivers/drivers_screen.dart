import 'package:flutter/material.dart';

import 'drivers_controller.dart';

class DriversScreen extends StatefulWidget {
  const DriversScreen({super.key, required this.controller});

  final DriversController controller;

  @override
  State<DriversScreen> createState() => _DriversScreenState();
}

class _DriversScreenState extends State<DriversScreen> {
  DriversController get _drivers => widget.controller;

  @override
  void initState() {
    super.initState();
    _drivers.load();
  }

  Future<void> _showAddDialog() async {
    final name = TextEditingController();
    final phone = TextEditingController();
    final added = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('New driver'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: name,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: phone,
              decoration: const InputDecoration(labelText: 'Phone'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Add'),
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

  /// Runs [action], then shows its error, if any, in a snackbar.
  Future<void> _act(Future<void> Function() action) async {
    await action();
    final error = _drivers.error;
    if (!mounted || error == null) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(error)));
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Drivers')),
    floatingActionButton: FloatingActionButton(
      onPressed: _showAddDialog,
      child: const Icon(Icons.add),
    ),
    body: ListenableBuilder(
      listenable: _drivers,
      builder: (context, _) {
        final drivers = _drivers.drivers;
        final error = _drivers.error;
        if (drivers == null) {
          return Center(
            child: error == null
                ? const CircularProgressIndicator()
                : Text(error),
          );
        }
        if (drivers.isEmpty) {
          return const Center(child: Text('No drivers yet.'));
        }
        return RefreshIndicator(
          onRefresh: _drivers.load,
          child: ListView(
            children: [
              for (final driver in drivers)
                ListTile(
                  title: Text(driver.name),
                  subtitle: Text(driver.phone),
                  leading: Switch(
                    value: driver.isActive,
                    onChanged: (_) => _act(() => _drivers.toggle(driver)),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => _act(() => _drivers.remove(driver)),
                  ),
                ),
            ],
          ),
        );
      },
    ),
  );
}
