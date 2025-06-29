import 'package:flutter/material.dart';

class CustomDownloadIcon extends StatelessWidget {
  final VoidCallback onPressed;
  final double size;
  final Color? color;
  final bool isLoading;

  const CustomDownloadIcon({
    Key? key,
    required this.onPressed,
    this.size = 28,
    this.color,
    this.isLoading = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: isLoading ? null : onPressed,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color:
                color?.withAlpha((0.1 * 255).toInt()) ??
                Colors.blue.withAlpha((0.1 * 255).toInt()),
            borderRadius: BorderRadius.circular(12),
          ),
          child:
              isLoading
                  ? SizedBox(
                    width: size,
                    height: size,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        color ?? Colors.blue,
                      ),
                    ),
                  )
                  : Icon(
                    Icons.download_rounded,
                    size: size,
                    color: color ?? Colors.blue,
                  ),
        ),
      ),
    );
  }
}
