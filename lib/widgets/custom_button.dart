import 'package:flutter/material.dart';
import 'package:scholar_chat/widgets/constants.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    this.onTap,
    this.isLoading = false,
    this.enabled = true,
  });
  final String text;
  final VoidCallback? onTap;
  final bool isLoading;
  final bool enabled;
  @override
  Widget build(BuildContext context) {
    final bool canTap = enabled && !isLoading && onTap != null;
    return GestureDetector(
      onTap: canTap ? onTap : null,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: canTap ? kButtonColor : kButtonColor.withOpacity(0.6),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: isLoading
              ? const SizedBox(
                  height: 18,
                  width: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.black),
                  ),
                )
              : Text(
                  text,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
      ),
    );
  }
}
