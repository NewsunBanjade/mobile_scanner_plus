import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_scanner_plus/src/enums/camera_lens_type.dart';
import 'package:mobile_scanner_plus/src/mobile_scanner_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('controller initializes with default lens type (any)', () {
    final controller = MobileScannerController(autoStart: false);

    expect(controller.lensType, CameraLensType.any);
    expect(controller.useOcr, isFalse);
  });

  test('controller can be created with all lens types', () {
    for (final lensType in CameraLensType.values) {
      final controller = MobileScannerController(
        autoStart: false,
        lensType: lensType,
      );

      expect(controller.lensType, lensType);
    }
  });

  test('controller can enable OCR mode', () {
    final controller = MobileScannerController(autoStart: false, useOcr: true);

    expect(controller.useOcr, isTrue);
  });
}
