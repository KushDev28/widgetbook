import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart' as svg_provider;

class AppSvg {
  AppSvg._();

  static Widget asset(
      String assetName, {
        double? width,
        String? darkAssetName,
        double? height,
        BoxFit fit = BoxFit.contain,
        Color? color,
        alignment = Alignment.center,
        BlendMode colorBlendMode = BlendMode.srcIn,
        bool matchTextDirection = false,
        String? semanticsLabel,
        bool? allowDrawingOutsideViewBox,
      }) {
    if (kIsWeb) {
      return Consumer(
        builder: (context, ref, child) => Image.network(
         darkAssetName
          ??assetName,
          width: width,
          height: height,
          fit: fit,
          color: color,
          alignment: alignment,
          matchTextDirection: matchTextDirection,
        ),
      );
    }
    return Consumer(
      builder: (context, ref, child) => SvgPicture.asset(
        darkAssetName??
            assetName,
        width: width,
        height: height,
        fit: fit,
        alignment: alignment,
        colorFilter: color == null
            ? null
            : ColorFilter.mode(
          color,
          colorBlendMode,
        ),
        matchTextDirection: matchTextDirection,
        semanticsLabel: semanticsLabel,
      ),
    );
  }

  static ImageProvider provider(
      String assetName, {
        Color? color,
        Size? size,
      }) {
    return svg_provider.Svg(
      assetName,
      color: color,
      size: size,
    );
  }
}
