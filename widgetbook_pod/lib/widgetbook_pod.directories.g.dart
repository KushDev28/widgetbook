// dart format width=80
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_import, prefer_relative_imports, directives_ordering

// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AppGenerator
// **************************************************************************

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:widgetbook/widgetbook.dart' as _widgetbook;
import 'package:widgetbook_pod/widget_book/screen/screens.dart'
    as _widgetbook_pod_widget_book_screen_screens;
import 'package:widgetbook_pod/widget_book/widget_book_ui/app_button.dart'
    as _widgetbook_pod_widget_book_widget_book_ui_app_button;
import 'package:widgetbook_pod/widget_book/widget_book_ui/app_primary_button.dart'
    as _widgetbook_pod_widget_book_widget_book_ui_app_primary_button;
import 'package:widgetbook_pod/widget_book/widget_book_ui/app_text_form_field.dart'
    as _widgetbook_pod_widget_book_widget_book_ui_app_text_form_field;
import 'package:widgetbook_pod/widget_book/widget_book_ui/app_text_widget.dart'
    as _widgetbook_pod_widget_book_widget_book_ui_app_text_widget;

final directories = <_widgetbook.WidgetbookNode>[
  _widgetbook.WidgetbookCategory(
    name: 'view',
    children: [
      _widgetbook.WidgetbookFolder(
        name: 'core',
        children: [
          _widgetbook.WidgetbookFolder(
            name: 'components',
            children: [
              _widgetbook.WidgetbookLeafComponent(
                name: 'AppButton',
                useCase: _widgetbook.WidgetbookUseCase(
                  name: 'App Button',
                  builder: _widgetbook_pod_widget_book_widget_book_ui_app_button
                      .appButtonUseCase,
                ),
              ),
              _widgetbook.WidgetbookLeafComponent(
                name: 'AppPrimaryButton',
                useCase: _widgetbook.WidgetbookUseCase(
                  name: 'AppPrimaryButton',
                  builder:
                      _widgetbook_pod_widget_book_widget_book_ui_app_primary_button
                          .appPrimaryButtonUseCase,
                ),
              ),
              _widgetbook.WidgetbookLeafComponent(
                name: 'AppTextFormField',
                useCase: _widgetbook.WidgetbookUseCase(
                  name: 'Default',
                  builder:
                      _widgetbook_pod_widget_book_widget_book_ui_app_text_form_field
                          .appTextFormFieldUseCase,
                ),
              ),
              _widgetbook.WidgetbookLeafComponent(
                name: 'AppTextWidget',
                useCase: _widgetbook.WidgetbookUseCase(
                  name: 'AppTextWidget',
                  builder:
                      _widgetbook_pod_widget_book_widget_book_ui_app_text_widget
                          .appTextWidgetUseCase,
                ),
              ),
            ],
          ),
        ],
      ),
    ],
  ),
  _widgetbook.WidgetbookFolder(
    name: 'screens',
    children: [
      _widgetbook.WidgetbookFolder(
        name: 'login_screen',
        children: [
          _widgetbook.WidgetbookComponent(
            name: 'LoginScreen',
            useCases: [
              _widgetbook.WidgetbookUseCase(
                name: 'Login – Error',
                builder: _widgetbook_pod_widget_book_screen_screens.loginError,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'Login – Idle',
                builder: _widgetbook_pod_widget_book_screen_screens.loginIdle,
              ),
              _widgetbook.WidgetbookUseCase(
                name: 'Login – Loading',
                builder:
                    _widgetbook_pod_widget_book_screen_screens.loginLoading,
              ),
            ],
          ),
        ],
      ),
    ],
  ),
];
