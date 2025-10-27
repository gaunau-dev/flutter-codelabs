import 'package:flutter/material.dart';

class WrappedAvatar extends StatelessWidget {
  final double avatarRadius;

  final AssetImage assetImage;

  const WrappedAvatar({
    super.key,
    required this.assetImage,
    required this.avatarRadius,
  });

  @override
  Widget build(BuildContext context) {
    final double outterRadius = avatarRadius * 0.05;

    final color = Theme.of(context).colorScheme;

    return Stack(
      children: [
        Container(
          padding: EdgeInsets.all(outterRadius < 1.5 ? 1.5 : outterRadius),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              transform: GradientRotation(-45 * 3.1416 / 180),
              colors: [Colors.green, Colors.lightGreenAccent],
            ),
          ),
          child: CircleAvatar(
            radius: avatarRadius,
            backgroundColor: color.surface,
            child: CircleAvatar(
              radius: avatarRadius - outterRadius,
              backgroundImage: assetImage,
            ),
          ),
        ),
      ],
    );
  }
}
