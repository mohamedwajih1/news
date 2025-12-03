import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/widgets/custom_drawer.dart';
import '../home_screen/provider/home_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final home = context.watch<HomeProvider>();

    return Scaffold(
      appBar: home.searching
          ? null
          : AppBar(
              title: Text(home.pageTitle),
              actions: [
                if (home.currentTab == 1)
                  IconButton(
                    icon: const Icon(Icons.search),
                    onPressed: home.startSearch,
                  ),
              ],
            ),
      drawer: const Drawer(child: CustomDrawer()),
      body: home.tabs[home.currentTab],
    );
  }
}
