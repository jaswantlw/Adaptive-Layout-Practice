import 'package:flutter/material.dart';
import '../layout/responsive.dart';
import '../widgets/header_section.dart';
import '../widgets/navigation_panel.dart';
import '../widgets/item_tile.dart';

class AdaptiveLayout extends StatelessWidget {
  const AdaptiveLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (Responsive.isMobile(constraints.maxWidth)) {
          return _buildMobileLayout(context);
        } else {
          return _buildWideLayout(context);
        }
      },
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Adaptive Layout')),
      drawer: const Drawer(child: NavigationPanel()),
      body: _buildContent(),
    );
  }

  Widget _buildWideLayout(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Adaptive Layout')),
      body: Row(
        children: [
          const NavigationPanel(),
          Expanded(child: _buildContent()),
        ],
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      children: [
        const HeaderSection(),
        Expanded(
          child: ListView.builder(
            itemCount: 9,
            itemBuilder: (context, index) {
              return ItemTile(
                title: 'Main Item ${index + 1}',
                subtitle: 'Subtext goes here',
              );
            },
          ),
        ),
      ],
    );
  }
}
