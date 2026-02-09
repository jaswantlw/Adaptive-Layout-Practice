import 'package:flutter/material.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 600;
        final height = isWide ? 100.0 : 80.0;
        final logoSize = isWide ? 48.0 : 48.0;
        final fontSize = isWide ? 24.0 : 28.0;

        return Container(
          height: height,
          width: double.infinity,
          color: Colors.blue,
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FlutterLogo(size: logoSize),
                const SizedBox(width: 16),
                Text(
                  'Header Content',
                  style: TextStyle(
                    fontSize: fontSize,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
