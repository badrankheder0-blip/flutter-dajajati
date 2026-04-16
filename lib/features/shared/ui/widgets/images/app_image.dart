import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:dajajati/app/core/http/end_points.dart';
import 'package:dajajati/features/shared/ui/widgets/images/app_icon.dart';
import 'package:dajajati/features/shared/ui/widgets/loading/custom_shimmer.dart';
import 'package:dajajati/ui/ui_assets.dart';
import 'package:flutter/material.dart';

class AppImage extends StatelessWidget {
  const AppImage({
    super.key,
    required this.image,
    required this.width,
    required this.height,
    this.fit = BoxFit.contain,
    this.isCircle = false,
    this.radius,
    this.errorWidget,
    this.imageColor,
    this.withCache = true,
    this.withBaseUrl = false,
    this.roundedTopCorners = false,
    this.topCornersRadius,
  });

  final String image;
  final double width;
  final double height;
  final BoxFit fit;
  final bool isCircle;
  final double? radius;
  final Widget? errorWidget;
  final Color? imageColor;
  final bool withCache;
  final bool withBaseUrl;
  final bool roundedTopCorners;
  final double? topCornersRadius;

  Future<Size> getImageSize(String url) async {
    final Completer<Size> completer = Completer();

    final image = NetworkImage(url);
    image
        .resolve(const ImageConfiguration())
        .addListener(
          ImageStreamListener((ImageInfo info, bool _) {
              final myImage = info.image;
            completer.complete(
              Size(myImage.width.toDouble(), myImage.height.toDouble()),
            );
          }),
        );

    return completer.future;
  }

  @override
  Widget build(final BuildContext context) => CachedNetworkImage(
    imageUrl: withCache
        ? withBaseUrl
        ? EndPoints.baseUrl + image
        : image
        : getNoCacheUrl(),
    width: width,
    height: height,
    fit: fit,
    errorListener: (final Object e) {},
    // maxWidthDiskCache: (size.width * .7).toInt(),
    // maxHeightDiskCache: (size.height * .7).toInt(),
    imageBuilder:
        (
        final BuildContext context,
        final ImageProvider<Object> imageProvider,
        ) => _buildImageContainer(imageProvider),
    errorWidget:
        (
        final BuildContext context,
        final String url,
        final Object error,
        ) => _buildErrorWidget(context),
    // placeholder: (context, url) => CustomShimmer(child: _buildProgressContainer(url)),
    progressIndicatorBuilder:
        (
        final BuildContext context,
        final String url,
        final DownloadProgress progress,
        ) => CustomShimmer(child: _buildProgressContainer(url)),
  );

  String getNoCacheUrl() =>
      '$image?timestamp=${DateTime.now().millisecondsSinceEpoch}';

  /// Calculates a safe aspect ratio that handles edge cases
  double get _safeAspectRatio {
    if (height <= 0 || !height.isFinite) return 1.0;
    if (width <= 0 || !width.isFinite) return 1.0;
    final ratio = width / height;
    return ratio.isFinite ? ratio : 1.0;
  }

  /// Builds the main image container with safe aspect ratio
  Widget _buildImageContainer(ImageProvider imageProvider) {
    final container = Container(
      decoration: BoxDecoration(
        shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: isCircle
            ? null
            : roundedTopCorners
            ? BorderRadius.only(
                topLeft: Radius.circular(topCornersRadius ?? radius ?? 0),
                topRight: Radius.circular(topCornersRadius ?? radius ?? 0),
              )
            : BorderRadius.circular(radius ?? 0),
        image: DecorationImage(
          image: imageProvider,
          colorFilter: imageColor != null
              ? ColorFilter.mode(imageColor!, BlendMode.srcIn)
              : null,
          fit: fit,
        ),
      ),
    );
    if (width.isFinite && height.isFinite && width > 0 && height > 0) {
      return AspectRatio(aspectRatio: _safeAspectRatio, child: container);
    }

    return container;
  }

  /// Builds the error widgets with safe aspect ratio
  Widget _buildErrorWidget(BuildContext context) {
    final errorContainer =
        errorWidget ??
        Container(
          decoration: BoxDecoration(
            shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
            borderRadius: isCircle
                ? null
                : roundedTopCorners
                ? BorderRadius.only(
                    topLeft: Radius.circular(topCornersRadius ?? radius ?? 0),
                    topRight: Radius.circular(topCornersRadius ?? radius ?? 0),
                  )
                : BorderRadius.circular(radius ?? 0),
          ),
          child: const AppIcon(
            icon: UiAssets.imagePlaceHolder,
            fit: BoxFit.cover,
          ),
        );

    // Only use AspectRatio if we have finite dimensions
    if (width.isFinite && height.isFinite && width > 0 && height > 0) {
      return AspectRatio(aspectRatio: _safeAspectRatio, child: errorContainer);
    }
    return errorContainer;
  }

  /// Builds the progress container with safe aspect ratio
  Widget _buildProgressContainer(String url) {
    final progressContainer = Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: isCircle
            ? null
            : roundedTopCorners
            ? BorderRadius.only(
                topLeft: Radius.circular(topCornersRadius ?? radius ?? 0),
                topRight: Radius.circular(topCornersRadius ?? radius ?? 0),
              )
            : BorderRadius.circular(radius ?? 0),
        image: DecorationImage(image: NetworkImage(url), fit: fit),
      ),
    );

    // Only use AspectRatio if we have finite dimensions
    if (width.isFinite && height.isFinite && width > 0 && height > 0) {
      return AspectRatio(
        aspectRatio: _safeAspectRatio,
        child: progressContainer,
      );
    }
    return progressContainer;
  }
}
