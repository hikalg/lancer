import 'package:flutter/material.dart';
import 'package:fieldflow/screens/home/today.dart';
import 'package:fieldflow/screens/home/orders.dart';
import 'package:fieldflow/screens/home/inventory.dart';
import 'package:fieldflow/screens/home/analytics.dart';
import 'package:fieldflow/screens/home/account.dart';

final List<Widget> homeViews = [
  TodayView(),
  OrdersView(),
  InventoryView(),
  AnalyticsView(),
  AccountView(),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  int homeIdx = 0; // home screen index

  @override
  Widget build(BuildContext context) => Scaffold(
    bottomNavigationBar: NavigationBar(
      onDestinationSelected: (int index) => {
        setState(() {
          // array overflow guard condition - prevents crashing
          if (homeIdx >= homeViews.length) {
            homeIdx = homeViews.length - 1;
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("No view found - falling back to last view"),
              ),
            );
          } else {
            homeIdx = index;
          }
        }),
      },
      selectedIndex: homeIdx,
      destinations: [
        NavigationDestination(
          icon: Icon(Icons.today_outlined),
          selectedIcon: Icon(Icons.today),
          label: "Today",
        ),
        NavigationDestination(
          icon: Icon(Icons.sell_outlined),
          selectedIcon: Icon(Icons.sell),
          label: "Orders",
        ),
        NavigationDestination(
          icon: Icon(Icons.inventory_outlined),
          selectedIcon: Icon(Icons.inventory),
          label: "Inventory",
        ),
        NavigationDestination(
          icon: Icon(Icons.analytics_outlined),
          selectedIcon: Icon(Icons.analytics),
          label: "Analytics",
        ),
        NavigationDestination(
          icon: Icon(Icons.account_circle_outlined),
          selectedIcon: Icon(Icons.account_circle),
          label: "Account",
        ),
      ],
    ),
    body: homeViews[homeIdx],
  );
}
