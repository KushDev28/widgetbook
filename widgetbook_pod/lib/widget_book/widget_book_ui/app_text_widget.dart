import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_pod/components/ui/app_text_widget.dart' show AppTextWidget;
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

@widgetbook.UseCase(
  name: 'AppTextWidget',
  type: AppTextWidget,
  path: '[view]/core/components',
)
Scaffold appTextWidgetUseCase(BuildContext context) {
  final fontSize = context.knobs.double.slider(
    label: 'Font Size',
    min: 10,
    max: 40,
    initialValue: 16,
  );

  final fontWeight = context.knobs.list<FontWeight>(
    label: 'Font Weight',
    options: const [
       FontWeight.normal,
       FontWeight.w500,
       FontWeight.bold,
    ],
  );

  final textAlign = context.knobs.list<TextAlign>(
    label: 'Text Align',
    options: const [
      TextAlign.left,
     TextAlign.center,
     TextAlign.right,
     TextAlign.justify,
    ],
  );

  final maxLines = context.knobs.int.slider(
    label: 'Max Lines',
    min: 1,
    max: 5,
    initialValue: 2,
  );

  final overflow = context.knobs.list<TextOverflow>(
    label: 'Overflow',
    options: const [
      TextOverflow.clip,
      TextOverflow.ellipsis,
      TextOverflow.fade,
      TextOverflow.visible,
    ],
  );

  final text = context.knobs.string(
    label: 'Text',
    initialValue:
    'This is AppTextWidget. Use Widgetbook knobs to test text style, alignment, max lines and overflow behavior.',
  );

  return Scaffold(
    appBar: AppBar(
      title: const Text('AppTextWidget'),
    ),
    body: Padding(
      padding: const EdgeInsets.all(16.0),
      child: AppTextWidget(
        text,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: Colors.black,
        ),
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
      ),
    ),
  );
}
