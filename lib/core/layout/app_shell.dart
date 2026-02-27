import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:taskflow/features/categories/categories_screen.dart';
import 'package:taskflow/features/dashboard/dashboard_screen.dart';
import 'package:taskflow/features/settings/settings_screen.dart';
import 'package:taskflow/features/tasks/widgets/taskscreen.dart';

final navigationIndexProvider = StateProvider<int>((ref) => 0);

class AppShell extends ConsumerWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = ref.watch(navigationIndexProvider);
    final screenWidth = MediaQuery.of(context).size.width;

    if (screenWidth >= 1100) {
      return _DesktopLayout(index: index);
    } else if (screenWidth >= 700) {
      return _TabletLayout(index: index);
    } else {
      return _MobileLayout(index: index);
    }
  }
}

const _destinations = [
  NavigationDestination(
    icon: Icon(Icons.dashboard_outlined),
    selectedIcon: Icon(Icons.dashboard),
    label: 'Dashboard',
  ),
  NavigationDestination(
    icon: Icon(Icons.task_outlined),
    selectedIcon: Icon(Icons.task),
    label: 'Tasks',
  ),
  NavigationDestination(
    icon: Icon(Icons.category_outlined),
    selectedIcon: Icon(Icons.category),
    label: 'Categories',
  ),
  NavigationDestination(
    icon: Icon(Icons.settings_outlined),
    selectedIcon: Icon(Icons.settings),
    label: 'Settings',
  ),
];

class _MobileLayout extends ConsumerWidget {
  final int index;
  const _MobileLayout({required this.index});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: _screens[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        destinations: _destinations,
        onDestinationSelected: (value) {
          ref.read(navigationIndexProvider.notifier).state = value;
        },
      ),
    );
  }
}

class _TabletLayout extends ConsumerWidget {
  final int index;
  const _TabletLayout({required this.index});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: index,
            onDestinationSelected: (value) {
              ref.read(navigationIndexProvider.notifier).state = value;
            },
            labelType: NavigationRailLabelType.all,
            destinations: _destinations
                .map((d) => NavigationRailDestination(
                      icon: d.icon,
                      selectedIcon: d.selectedIcon,
                      label: Text(d.label),
                    ))
                .toList(),
          ),
          const VerticalDivider(width: 1),
          Expanded(child: _screens[index]),
        ],
      ),
    );
  }
}

class _DesktopLayout extends ConsumerWidget {
  final int index;
  const _DesktopLayout({required this.index});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Row(
        children: [
          Container(
            width: 260,
            padding: const EdgeInsets.symmetric(vertical: 24),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              border: Border(
                right: BorderSide(
                  color: Theme.of(context).dividerColor,
                ),
              ),
            ),
            child: Column(
              children: [
                const Text(
                  "TaskFlow",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 32),
                ...List.generate(_destinations.length, (i) {
                  final selected = i == index;
                  return ListTile(
                    leading: selected
                        ? _destinations[i].selectedIcon
                        : _destinations[i].icon,
                    title: Text(_destinations[i].label),
                    selected: selected,
                    onTap: () {
                      ref.read(navigationIndexProvider.notifier).state = i;
                    },
                  );
                }),
              ],
            ),
          ),
          Expanded(child: _screens[index]),
        ],
      ),
    );
  }
}

const _screens = [
  DashboardScreen(),
  TasksScreen(),
  CategoriesScreen(),
  SettingsScreen(),
];
