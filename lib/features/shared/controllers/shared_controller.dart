import 'dart:async';
import 'dart:developer';
import 'dart:io';
import 'dart:typed_data';

import 'package:dajajati/app/core/http/api_helper_mixin.dart';
import 'package:dajajati/app/core/http/dio_client.dart';
import 'package:dajajati/app/core/http/network_info.dart';
import 'package:dajajati/features/shared/domain/repository/shared_repository.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';

import '../../../app/core/http/end_points.dart';

class SharedController extends GetxController with ApiHelperMixin {
  final _sharedRepo = Get.find<SharedRepository>();
  final _dioClient = Get.find<DioClient>();
  final _networkInfo = Get.find<NetworkInfo>();

  late File _cacheFile;
  StreamSubscription<List<int>>? _downloadSub;

  final RxBool _isFileCompleted = false.obs;
  final RxString _splashFilePath = ''.obs;
  final RxBool loading = false.obs;
  final Rxn<Uint8List> bytes = Rxn<Uint8List>();

  bool get isFileCompleted => _isFileCompleted.value;

  String get splashFilePath => _splashFilePath.value;

  set isFileCompleted(bool value) => _isFileCompleted.value = value;

  set splashFilePath(String value) => _splashFilePath.value = value;

  Future<void> getSplash() async {
    loading(true);
    try {
      final dir = await getApplicationDocumentsDirectory();
      final videosDir = Directory('${dir.path}/splashies');
      if (videosDir.existsSync()) {
        final files = videosDir.listSync();
        if (files.isNotEmpty) {
          final file = files.first;
          if (file is File) {
            isFileCompleted = true;
            splashFilePath = file.path;
            log(file.path, name: 'Splash Path Cached');
            bytes(await file.readAsBytes());
          }
        }
      }
    } catch (e) {
      log(e.toString(), name: 'Splash Cache Read Error');
    }

    await executeApi(
      action: () async {
        // splashFilePath = '';
        _sharedRepo.getSplashs().then((data) async {
          final dir = await getApplicationDocumentsDirectory();
          final videosDir = Directory('${dir.path}/splashies');

          if (data.id != 0) {
            // Clean up old splashes that do not match the new one
            if (videosDir.existsSync()) {
              final files = videosDir.listSync();
              for (var f in files) {
                if (f is File && !f.path.endsWith('${data.name}.gif')) {
                  f.deleteSync();
                }
              }
            }
            await _initPlayerAndCache(EndPoints.downloadSplash, data.name);
          } else {
            if (videosDir.existsSync()) {
              videosDir.deleteSync(recursive: true);
            }
            isFileCompleted = false;
            splashFilePath = '';
          }
        });
      },
    );

    loading(false);
  }

  Future<void> _initPlayerAndCache(String file, String fileName) async {
    _cacheFile = await _buildCacheFile(file, fileName);

    if (await _networkInfo.checkRealConnection()) {
      final existingBytes = await _existingLocalBytes();
      final totalRemoteBytes = await _tryGetRemoteSize(file);

      if (totalRemoteBytes != null) {
        final isComplete = existingBytes == totalRemoteBytes;

        isFileCompleted = isComplete;

        if (isComplete) {
          splashFilePath = _cacheFile.path;
          log(_cacheFile.path, name: 'Splash Path');
          return;
        }

        if (existingBytes > totalRemoteBytes) {
          // If local file is larger than remote, it's likely a different file or corrupted.
          // Delete it and start from scratch.
          if (await _cacheFile.exists()) {
            await _cacheFile.delete();
          }
          isFileCompleted = false;
          await _startBackgroundDownload(0, file);
          return;
        }
      }

      if (existingBytes > 0) {
        _startBackgroundDownload(existingBytes, file);
      } else {
        _startBackgroundDownload(0, file);
      }
    } else {
      if (await _cacheFile.exists()) {
        isFileCompleted = true;
        splashFilePath = _cacheFile.path;
        log(_cacheFile.path, name: 'Splash Path');
      }
    }
  }

  Future<File> _buildCacheFile(String url, String fileN) async {
    final dir = await getApplicationDocumentsDirectory();

    final videosDir = Directory('${dir.path}/splashies');

    await videosDir.create(recursive: true);

    final fileName = '$fileN.gif';

    return File('${videosDir.path}/$fileName');
  }

  Future<int> _existingLocalBytes() async {
    if (await _cacheFile.exists()) {
      final stat = await _cacheFile.stat();
      return stat.size;
    }

    return 0;
  }

  Future<int?> _tryGetRemoteSize(String url) async {
    final dio = _dioClient.getInstance();

    try {
      // Try with HEAD first to get Content-Length
      final response = await dio.head(url);
      final contentLength = response.headers.value('content-length');
      if (contentLength != null) {
        return int.tryParse(contentLength);
      }
    } catch (_) {
      // If HEAD fails, proceed to GET
    }

    try {
      // Try GET with Range
      final responseGet = await dio.get(
        url,
        options: Options(headers: {'Range': 'bytes=0-0'}),
      );

      final contentRange = responseGet.headers.value('content-range');
      if (contentRange != null) {
        final total = contentRange.split('/').last;
        return int.tryParse(total);
      }

      final contentLengthGet = responseGet.headers.value('content-length');
      if (contentLengthGet != null) {
        return int.tryParse(contentLengthGet);
      }
    } catch (_) {
      // Final catch for all GET attempts
    }

    return null;
  }

  Future<void> _startBackgroundDownload(int existingBytes, String file) async {
    final dio = _dioClient.getInstance();

    final headers = Map<String, dynamic>.from(dio.options.headers);

    if (existingBytes > 0) {
      headers['Range'] = 'bytes=$existingBytes-';
    }

    try {
      final response = await dio.get<ResponseBody>(
        file,
        options: Options(
          responseType: ResponseType.stream,
          headers: headers,
          maxRedirects: 100,
          followRedirects: true,
        ),
      );

      final stream = response.data!.stream;

      final sink = _cacheFile.openWrite(
        mode: existingBytes > 0 ? FileMode.append : FileMode.write,
      );

      _downloadSub = stream.listen(
        (chunk) {
          sink.add(chunk);
        },
        onError: (e, st) async {
          await sink.close();
        },
        onDone: () async {
          await sink.flush();
          await sink.close();

          isFileCompleted = true;
          splashFilePath = _cacheFile.path;
          log(_cacheFile.path, name: 'Splash Path Downloaded');

          if (await _cacheFile.exists()) {
            bytes(await _cacheFile.readAsBytes());
          }
        },
        cancelOnError: true,
      );
    } catch (e) {
      return;
    }
  }

  @override
  void onClose() {
    _downloadSub?.cancel();
    _isFileCompleted.close();
    _splashFilePath.close();
    super.onClose();
  }
}
