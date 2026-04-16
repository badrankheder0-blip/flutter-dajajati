import 'dart:io';

import 'package:better_player_plus/better_player_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class LoopingVideo extends StatefulWidget {
  final String path; // assets/videos/intro.mp4
  const LoopingVideo({super.key, required this.path});

  @override
  State<LoopingVideo> createState() => _LoopingVideoState();
}

class _LoopingVideoState extends State<LoopingVideo> {
  BetterPlayerController? _controller;

  @override
  void initState() {
    initController();
    super.initState();
  }

  Future<void> initController() async {
    final file = await assetToFile(widget.path);
    final dataSource = BetterPlayerDataSource(
      BetterPlayerDataSourceType.file,
      file.path,
    );

    _controller = BetterPlayerController(
      const BetterPlayerConfiguration(
        autoPlay: true,
        looping: true,
        fit: BoxFit.contain,
        handleLifecycle: true,
        controlsConfiguration: BetterPlayerControlsConfiguration(
          showControls: false,
          showControlsOnInitialize: false,
          backgroundColor: Colors.transparent,
        ),
      ),
      betterPlayerDataSource: dataSource,
    );
    setState(() {});
  }

  Future<File> assetToFile(String assetPath) async {
    // Load asset bytes
    final ByteData data = await rootBundle.load(assetPath);
    final Uint8List bytes = data.buffer.asUint8List();

    // Get temp directory
    final Directory dir = await getApplicationDocumentsDirectory();

    // Create file path
    final File file = File(p.join(dir.path, p.basename(assetPath)));

    // Write bytes
    await file.writeAsBytes(bytes, flush: true);

    return file;
  }

  @override
  Widget build(BuildContext context) {
    return _controller == null
        ? const SizedBox.shrink()
        : BetterPlayer(controller: _controller!);
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }
}
