import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  final bool disabled;
  final bool isBusy;
  final String label;
  final VoidCallback onPressed;
  final double buttonHeight;
  final double? buttonWidth;
  final bool wrapWidth;
  final Color borderColor;
  final double borderRadius;
  final Color buttonBgColor;
  final Color textColor;
  final TextOverflow textOverFlow;
  final TextAlign textAlignment;
  final double fontSize;
  final String? localErrorMessage;
  final bool showLocalErrorMessage;
  final FontWeight fontWeight;
  final double? letterSpacing;
  final MainAxisAlignment mainAxisAlignment;
  final MainAxisSize mainAxisSize;
  final Color circularLoaderColor;

  const AppButton({
    super.key,
    this.disabled = false,
    this.isBusy = false,
    required this.label,
    required this.onPressed,
    this.buttonHeight = 40,
    this.buttonWidth,
    this.borderColor = Colors.blue,
    this.borderRadius = 8,
    this.buttonBgColor = Colors.blue,
    this.textColor = Colors.white,
    this.textOverFlow = TextOverflow.ellipsis,
    this.textAlignment = TextAlign.center,
    this.fontSize = 16,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.mainAxisSize = MainAxisSize.min,
    this.localErrorMessage,
    this.showLocalErrorMessage = false,
    this.fontWeight = FontWeight.w500,
    this.letterSpacing,
    this.wrapWidth = false,
    this.circularLoaderColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: mainAxisAlignment,
      mainAxisSize: mainAxisSize,
      children: [
        if (showLocalErrorMessage && localErrorMessage != null) ...[
          Text(
            localErrorMessage!,
            style: const TextStyle(color: Colors.red, fontSize: 12),
          ),
          const SizedBox(height: 10),
        ],
        IgnorePointer(
          ignoring: isBusy || disabled,
          child: GestureDetector(
            onTap: onPressed,
            child: Container(
              height: buttonHeight,
              width: wrapWidth ? null : buttonWidth ?? MediaQuery.of(context).size.width / 2,
              decoration: BoxDecoration(
                color: disabled ? Colors.grey : buttonBgColor,
                borderRadius: BorderRadius.circular(borderRadius),
                border: Border.all(color: borderColor),
              ),
              alignment: Alignment.center,
              child: isBusy
                  ? SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: circularLoaderColor,
                ),
              )
                  : Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  label,
                  textAlign: textAlignment,
                  overflow: textOverFlow,
                  style: TextStyle(
                    fontSize: fontSize,
                    color: textColor,
                    fontWeight: fontWeight,
                    letterSpacing: letterSpacing,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
