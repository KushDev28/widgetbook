// import 'package:flutter/material.dart';
// import 'package:widgetbook/widgetbook.dart';
// import 'package:widgetbook_pod/components/ui/app_svg.dart' show AppSvg;
// import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;
//
// @widgetbook.UseCase(
//   name: 'AppSvg Asset',
//   type: AppSvg,
//   path: '[view]/core/components',
// )
// Scaffold appSvgAssetUseCase(BuildContext context) {
//   final assetName = context.knobs.string(
//     label: 'Asset Name',
//     initialValue: 'assets/icons/ic_home.svg',
//   );
//
//   final width = context.knobs.double.slider(
//     label: 'Width',
//     min: 16,
//     max: 200,
//     initialValue: 48,
//   );
//
//   final height = context.knobs.double.slider(
//     label: 'Height',
//     min: 16,
//     max: 200,
//     initialValue: 48,
//   );
//
//   final fit = context.knobs.list<BoxFit>(
//     label: 'BoxFit',
//     options: BoxFit.values,
//     initialOption: BoxFit.contain,
//     labelBuilder: (value) => value.name,
//   );
//
//   final colorEnabled = context.knobs.boolean(
//     label: 'Apply Color',
//     initialValue: false,
//   );
//
//   final color = context.knobs.list<Color>(
//     label: 'Color',
//     options: const [
//       Colors.black,
//       Colors.red,
//       Colors.green,
//       Colors.blue,
//     ],
//     initialOption: Colors.black,
//     labelBuilder: (value) => value.toString(),
//   );
//
//   final matchTextDirection = context.knobs.boolean(
//     label: 'Match Text Direction',
//     initialValue: false,
//   );
//
//   return Scaffold(
//     appBar: AppBar(
//       title: const Text('AppSvg.asset'),
//     ),
//     body: Center(
//       child: AppSvg.asset(
//         assetName,
//         width: width,
//         height: height,
//         fit: fit,
//         color: colorEnabled ? color : null,
//         matchTextDirection: matchTextDirection,
//       ),
//     ),
//   );
// }
