import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;
import 'package:widgetbook_pod/components/ui/app_primary_button.dart' show AppPrimaryButton;


@widgetbook.UseCase(
  name: 'AppPrimaryButton',
  type: AppPrimaryButton,
  path: '[view]/core/components',
)
Scaffold appPrimaryButtonUseCase(BuildContext context) {
  final title = context.knobs.string(
    label: 'Title',
    initialValue: 'Primary Button',
  );

  final isLoading = context.knobs.boolean(
    label: 'Is Loading',
    initialValue: false,
  );

  final height = context.knobs.double.slider(
    label: 'Height',
    min: 36,
    max: 72,
    initialValue: 48,
  );

  return Scaffold(
    appBar: AppBar(
      title: const Text('AppPrimaryButton'),
    ),
    body: Padding(
      padding: const EdgeInsets.all(16.0),
      child: AppPrimaryButton(
        title: title,
        height: height,
        isLoading: isLoading,
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Primary button pressed'),
            ),
          );
        },
      ),
    ),
  );
}
