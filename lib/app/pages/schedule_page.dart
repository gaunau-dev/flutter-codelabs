import 'package:flutter/material.dart';

class SchedulePage extends StatelessWidget {
  const SchedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SafeArea(
      child: Center(
        child: Text(
          'Đây là trang Schedule của ứng dụng!',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
