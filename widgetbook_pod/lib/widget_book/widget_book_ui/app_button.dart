import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;
import 'package:widgetbook_pod/components/ui/app_button.dart' show AppButton;
@widgetbook.UseCase(
  name: 'App Button',
  type: AppButton,
  path: '[view]/core/components',
)
Widget appButtonUseCase(BuildContext context) {
  final label = context.knobs.string(
    label: 'Button Label',
    initialValue: 'Click Me',
  );

  final isBusy = context.knobs.boolean(
    label: 'Is Busy',
    initialValue: false,
  );

  final disabled = context.knobs.boolean(
    label: 'Disabled',
    initialValue: false,
  );

  final buttonHeight = context.knobs.double.slider(
    label: 'Button Height',
    min: 30,
    max: 80,
    initialValue: 40,
  );

  final wrapWidth = context.knobs.boolean(
    label: 'Wrap Width',
    initialValue: false,
  );

  final buttonWidth = wrapWidth
      ? null
      : context.knobs.double.slider(
          label: 'Button Width',
          min: 100,
          max: 300,
          initialValue: 150,
        );

  final buttonBgColor = context.knobs.list<Color>(
    label: 'Button Background Color',
    options: [
      Colors.blue.shade50,
      Colors.red.shade100,
      Colors.yellow.shade300,
      Colors.pink.shade400,
      Colors.orange.shade500,
    ],
  );

  final textColor = context.knobs.color(
    label: 'Text Color',
    initialValue: Colors.white,
  );

  final borderColor = context.knobs.color(
    label: 'Border Color',
    initialValue: buttonBgColor,
  );

  return Center(
    child: AppButton(
      label: label,
      isBusy: isBusy,
      disabled: disabled,
      buttonHeight: buttonHeight,
      buttonWidth: buttonWidth,
      wrapWidth: wrapWidth,
      buttonBgColor: buttonBgColor,
      borderColor: borderColor,
      textColor: textColor,
      onPressed: () {
        debugPrint('Button Pressed');
      },
    ),
  );
}
