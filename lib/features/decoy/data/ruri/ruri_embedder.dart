import 'dart:typed_data';

import 'package:dart_sentencepiece_tokenizer/dart_sentencepiece_tokenizer.dart';
import 'package:flutter_onnxruntime/flutter_onnxruntime.dart';

import 'embedding_math.dart';

/// Ruri v3 30m hidden size. The spike ticket says 768, which is the 310m size.
const ruriDimension = 256;

enum RuriPrefix {
  query('クエリ: '),
  passage('文章: ');

  const RuriPrefix(this.text);

  final String text;
}

class RuriEmbedder {
  RuriEmbedder._(this._session, this._tokenizer);

  static const modelInputIds = 'input_ids';
  static const modelAttentionMask = 'attention_mask';
  static const modelOutput = 'last_hidden_state';

  final OrtSession _session;
  final SentencePieceTokenizer _tokenizer;

  static Future<RuriEmbedder> load({
    required String modelPath,
    required String tokenizerPath,
  }) async {
    final tokenizer = await TokenizerJsonLoader.fromJsonFile(tokenizerPath);
    final session = await OnnxRuntime().createSession(modelPath);
    return RuriEmbedder._(session, tokenizer);
  }

  Future<Float32List> embed(
    String text, {
    RuriPrefix prefix = RuriPrefix.passage,
  }) async {
    final encoding = _tokenizer.encode('${prefix.text}$text');
    final tokenCount = encoding.ids.length;
    final inputIds = await OrtValue.fromList(Int64List.fromList(encoding.ids), [
      1,
      tokenCount,
    ]);
    final attentionMask = await OrtValue.fromList(
      Int64List.fromList(encoding.attentionMask),
      [1, tokenCount],
    );

    try {
      final outputs = await _session.run({
        modelInputIds: inputIds,
        modelAttentionMask: attentionMask,
      });
      final hidden = outputs.remove(modelOutput);
      if (hidden == null) {
        throw StateError('model produced no $modelOutput output');
      }
      try {
        final flat = await hidden.asFlattenedList();
        return meanPoolAndNormalise(
          flat.cast<num>(),
          encoding.attentionMask.toList(),
          ruriDimension,
        );
      } finally {
        await hidden.dispose();
        for (final output in outputs.values) {
          await output.dispose();
        }
      }
    } finally {
      await inputIds.dispose();
      await attentionMask.dispose();
    }
  }

  Future<void> dispose() => _session.close();
}
