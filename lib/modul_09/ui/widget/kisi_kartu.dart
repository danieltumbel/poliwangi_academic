import 'package:flutter/material.dart';

class KisiKartu extends StatelessWidget {
  const KisiKartu({
    super.key,
    required this.children,
  });

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 600 ? 2 : 1;

        if (columns == 1) {
          return ListView.separated(
            itemCount: children.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (_, index) => children[index],
          );
        }

        return GridView.builder(
          itemCount: children.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 3.4,
          ),
          itemBuilder: (_, index) => children[index],
        );
      },
    );
  }
}
