import 'dart:io';

import 'package:path_provider/path_provider.dart';

/// Pinned int8 export of ruri-v3-30m used by the spike.
///
/// The spike downloads on first run instead of committing ~42 MB of model to
/// the repository. First-launch downloads are its own ticket.
class RuriAssets {
  static const _revision = '639e9cb2dab3f877109fe12cd141eb9211079457';
  static const _base =
      'https://huggingface.co/keisuke-miyako/ruri-v3-30m-onnx-int8/resolve/'
      '$_revision';
  static const modelUrl = '$_base/model_quantized.onnx';
  static const tokenizerUrl = '$_base/tokenizer.json';

  Future<({String modelPath, String tokenizerPath})> ensure({
    void Function(double progress)? onProgress,
  }) async {
    final directory = Directory(
      '${(await getApplicationSupportDirectory()).path}/ruri',
    );
    await directory.create(recursive: true);
    final model = File('${directory.path}/model_quantized.onnx');
    final tokenizer = File('${directory.path}/tokenizer.json');

    await _downloadIfMissing(
      model,
      modelUrl,
      onProgress: (progress) => onProgress?.call(progress * 0.85),
    );
    await _downloadIfMissing(
      tokenizer,
      tokenizerUrl,
      onProgress: (progress) => onProgress?.call(0.85 + progress * 0.15),
    );

    return (modelPath: model.path, tokenizerPath: tokenizer.path);
  }

  Future<void> _downloadIfMissing(
    File file,
    String url, {
    void Function(double progress)? onProgress,
  }) async {
    if (await file.exists()) return;

    final part = File('${file.path}.part');
    final client = HttpClient();
    try {
      final response = await (await client.getUrl(Uri.parse(url))).close();
      if (response.statusCode != HttpStatus.ok) {
        throw HttpException('HTTP ${response.statusCode} for $url');
      }

      final total = response.contentLength;
      final sink = part.openWrite();
      var received = 0;
      await for (final chunk in response) {
        sink.add(chunk);
        received += chunk.length;
        if (total > 0) onProgress?.call(received / total);
      }
      await sink.close();
      await part.rename(file.path);
      onProgress?.call(1);
    } finally {
      client.close(force: true);
    }
  }
}
