// [DE-OCR] 日本語OCRの認識器が実機・エミュレータで動くことを確かめる
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image/image.dart' as img;
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  // モデルの同梱漏れは、ビルドと単体テストを通り、認識器を作った時点で初めて落ちる
  testWidgets('日本語の認識器で画像を処理できる', (tester) async {
    final file = File('${Directory.systemTemp.path}/ocr_probe.png');
    await file.writeAsBytes(
      img.encodePng(
        img.Image(width: 64, height: 64)..clear(img.ColorRgb8(255, 255, 255)),
      ),
    );
    final recognizer = TextRecognizer(script: TextRecognitionScript.japanese);
    try {
      final result = await recognizer.processImage(InputImage.fromFile(file));
      expect(result.text, isEmpty);
    } finally {
      await recognizer.close();
    }
  });
}
