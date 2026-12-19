import 'package:flutter/material.dart';
import 'package:homme_nouveau/core/data.dart';
import 'package:homme_nouveau/core/theme.dart';
import 'package:homme_nouveau/widgets/app_header.dart';

class BimensuelScreen extends StatefulWidget {
  const BimensuelScreen({super.key});

  @override
  State<BimensuelScreen> createState() => _BimensuelScreenState();
}

class _BimensuelScreenState extends State<BimensuelScreen> {
  double _scale = 1.0;

  void _zoomIn() {
    setState(() {
      _scale = (_scale * 1.2).clamp(0.5, 4.0);
    });
  }

  void _zoomOut() {
    setState(() {
      _scale = (_scale / 1.2).clamp(0.5, 4.0);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.text,
      body: SafeArea(
        child: Column(
          children: [
            const AppHeader(),
            Expanded(
              child: InteractiveViewer(
                minScale: 0.5,
                maxScale: 4.0,
                boundaryMargin: const EdgeInsets.all(20),
                child: Center(
                  child: Image.network(
                    bimensuelCoverUrl,
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) => Container(
                      color: Colors.white,
                      child: const Center(
                        child: Text(
                          'Numéro bimensuel',
                          style: TextStyle(color: AppColors.text),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              color: AppColors.text.withValues(alpha: 0.9),
              child: SafeArea(
                top: false,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _ZoomButton(
                      icon: Icons.zoom_out,
                      onPressed: _zoomOut,
                    ),
                    const SizedBox(width: 24),
                    _ZoomButton(
                      icon: Icons.zoom_in,
                      onPressed: _zoomIn,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ZoomButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _ZoomButton({required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: Icon(icon, color: Colors.white, size: 28),
      style: IconButton.styleFrom(
        backgroundColor: Colors.white24,
        padding: const EdgeInsets.all(12),
      ),
    );
  }
}
