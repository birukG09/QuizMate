import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_dimensions.dart';

/// Stands in for a feature that has not been built yet.
class ComingSoonScreen extends StatelessWidget {
  const ComingSoonScreen({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Text('$title is coming soon.', textAlign: TextAlign.center),
        ),
      ),
    );
  }
}
