import 'package:dajajati/features/shared/controllers/shared_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gif_view/gif_view.dart';
import 'package:dajajati/app/core/utils/extensions/design_extension.dart';

class SplashGifWidget extends StatefulWidget {
  const SplashGifWidget({
    super.key,
    required this.assetPath,
    required this.onFinished,
    this.fit = BoxFit.cover,
    this.backgroundColor = Colors.black,
  });

  final String assetPath; // fallback asset
  final VoidCallback onFinished;
  final BoxFit fit;
  final Color backgroundColor;

  @override
  State<SplashGifWidget> createState() => _SplashGifWidgetState();
}

class _SplashGifWidgetState extends State<SplashGifWidget> {
  // Uint8List? _bytes;
  final _sharedController = Get.find<SharedController>();

  @override
  void initState() {
    super.initState();
    getSplash();
  }

  Future<void> getSplash() async {
    await Get.find<SharedController>().getSplash();
    // await _loadGifFromFile();
  }

  // Future<void> _loadGifFromFile() async {
  //   if (_sharedController.splashFilePath.isNotEmpty) {
  //     final file = File(_sharedController.splashFilePath);
  //     if (await file.exists()) {
  //       final bytes = await file.readAsBytes();
  //       setState(() {
  //         _bytes = bytes;
  //       });
  //     }
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: widget.backgroundColor,
      child: SizedBox.expand(
        child: Obx(() {
          if (_sharedController.loading.value) {
            return const Center(child: CircularProgressIndicator());
          } else {
            return FittedBox(
              fit: widget.fit,
              child: SizedBox(
                width: 1.w(context),
                height: 1.h(context),
                child:
                    _sharedController.splashFilePath.isNotEmpty &&
                        _sharedController.bytes.value != null
                    ? GifView.memory(
                        _sharedController.bytes.value!,
                        fit: widget.fit,
                        loop: false,
                        autoPlay: true,
                        onFinish: widget.onFinished,
                      )
                    : GifView.asset(
                        widget.assetPath,
                        fit: widget.fit,
                        loop: false,
                        autoPlay: true,
                        onFinish: widget.onFinished,
                      ),
              ),
            );
          }
        }),
      ),
    );
  }

  @override
  void dispose() {
    // _loading.close();
    super.dispose();
  }
}
