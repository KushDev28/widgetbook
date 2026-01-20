import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_pod/components/ui/app_text_form_field.dart' show AppTextFormField;
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;


@widgetbook.UseCase(
  name: 'Default',
  type: AppTextFormField,
  path: '[view]/core/components',
)
Scaffold appTextFormFieldUseCase(BuildContext context) {
  final controller = TextEditingController(
    text: context.knobs.string(
      label: 'Initial Text',

    ),
  );

  return Scaffold(
    appBar: AppBar(
      title: const Text('AppTextFormField'),
    ),
    body: Padding(
      padding: const EdgeInsets.all(16.0),
      child: AppTextFormField(
        controller: controller,
        hint: context.knobs.string(
          label: 'Hint Text',
        ),
        keyboardType: context.knobs.list(
          label: 'Keyboard Type',

          options: const [
            TextInputType.text,
           TextInputType.emailAddress,
            TextInputType.number,
            TextInputType.phone,
          ],
        ),
        obscureText: context.knobs.boolean(
          label: 'Obscure Text',
        ),
      ),
    ),
  );
}
