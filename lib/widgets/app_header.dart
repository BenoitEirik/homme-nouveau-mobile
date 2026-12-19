import 'package:flutter/material.dart';

class AppHeader extends StatelessWidget {
  final VoidCallback? onSearchTap;
  final bool applySafeArea;

  const AppHeader({
    super.key,
    this.onSearchTap,
    this.applySafeArea = true,
  });

  @override
  Widget build(BuildContext context) {
    final header = Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.center,
            child: Image.asset(
              'assets/images/logo_large.png',
              height: 32,
              fit: BoxFit.contain,
            ),
          ),
          if (onSearchTap != null)
            Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                onPressed: onSearchTap,
                icon: const Icon(Icons.search, size: 28),
              ),
            ),
        ],
      ),
    );

    if (!applySafeArea) return header;

    return SafeArea(
      bottom: false,
      child: header,
    );
  }
}
