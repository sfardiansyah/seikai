import 'dart:io';

import 'package:crypto/crypto.dart';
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
  static const _model = _PinnedAsset(
    fileName: 'model_quantized.onnx',
    url: '$_base/model_quantized.onnx',
    bytes: 37074010,
    sha256: '9440e5aa5ede8668f6384eee3bc52470e1e313c985b6934ca8ba761410402893',
  );
  static const _tokenizer = _PinnedAsset(
    fileName: 'tokenizer.json',
    url: '$_base/tokenizer.json',
    bytes: 6724873,
    sha256: '0a94ac9a0a02c067bdef25b72ae9f4ee33f48f552e55988d444f6d25eeb1d062',
  );

  Future<({String modelPath, String tokenizerPath})> ensure({
    void Function(double progress)? onProgress,
  }) async {
    final directory = Directory(
      '${(await getApplicationSupportDirectory()).path}/ruri',
    );
    await directory.create(recursive: true);

    final model = await _ensureFile(
      directory,
      _model,
      onProgress: (progress) => onProgress?.call(progress * 0.85),
    );
    final tokenizer = await _ensureFile(
      directory,
      _tokenizer,
      onProgress: (progress) => onProgress?.call(0.85 + progress * 0.15),
    );

    return (modelPath: model.path, tokenizerPath: tokenizer.path);
  }

  Future<File> _ensureFile(
    Directory directory,
    _PinnedAsset asset, {
    void Function(double progress)? onProgress,
  }) async {
    final file = File('${directory.path}/${asset.fileName}');
    if (await file.exists()) {
      if (await file.length() == asset.bytes && await _matches(file, asset)) {
        return file;
      }
      await file.delete();
    }

    final part = File('${file.path}.part');
    final client = HttpClient();
    IOSink? sink;
    try {
      final response = await (await client.getUrl(Uri.parse(asset.url)))
          .close();
      if (response.statusCode != HttpStatus.ok) {
        throw HttpException('HTTP ${response.statusCode} for ${asset.url}');
      }
      final declared = response.contentLength;
      if (declared > 0 && declared != asset.bytes) {
        throw HttpException(
          'Expected ${asset.bytes} bytes for ${asset.url}, got $declared',
        );
      }

      sink = part.openWrite();
      var received = 0;
      await for (final chunk in response) {
        sink.add(chunk);
        received += chunk.length;
        if (declared > 0) onProgress?.call(received / declared);
      }
      await sink.close();
      sink = null;

      if (received != asset.bytes) {
        throw HttpException(
          'Truncated ${asset.url}: $received of ${asset.bytes} bytes',
        );
      }
      if (!await _matches(part, asset)) {
        throw FormatException('Checksum mismatch for ${asset.url}');
      }
      await part.rename(file.path);
      onProgress?.call(1);
      return file;
    } finally {
      if (sink != null) await sink.close();
      client.close(force: true);
      if (await part.exists()) await part.delete();
    }
  }

  Future<bool> _matches(File file, _PinnedAsset asset) async {
    final digest = await sha256.bind(file.openRead()).first;
    return digest.toString() == asset.sha256;
  }
}

class _PinnedAsset {
  const _PinnedAsset({
    required this.fileName,
    required this.url,
    required this.bytes,
    required this.sha256,
  });

  final String fileName;
  final String url;
  final int bytes;
  final String sha256;
}
