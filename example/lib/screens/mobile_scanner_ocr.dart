import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mobile_scanner_plus/mobile_scanner.dart';

/// Basic OCR-only scanner example.
class MobileScannerOcr extends StatefulWidget {
  /// Constructor for OCR Mobile Scanner example.
  const MobileScannerOcr({super.key});

  @override
  State<MobileScannerOcr> createState() => _MobileScannerOcrState();
}

class _MobileScannerOcrState extends State<MobileScannerOcr> {
  final MobileScannerController _controller = MobileScannerController(
    useOcr: true,
  );

  String? _lastText;

  void _handleCapture(BarcodeCapture capture) {
    if (!mounted) {
      return;
    }

    final first = capture.barcodes.firstOrNull;
    if (first == null) {
      return;
    }

    setState(() {
      _lastText = first.displayValue ?? first.rawValue ?? 'No text value';
    });
  }

  @override
  void dispose() {
    unawaited(_controller.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Basic OCR Scanner')),
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          MobileScanner(
            controller: _controller,
            onDetect: _handleCapture,
            overlayBuilder: (context, constraints) {
              return ScanWindowOverlay(
                controller: _controller,
                scanWindow: Rect.fromCenter(
                  center: MediaQuery.sizeOf(
                    context,
                  ).center(const Offset(0, -100)),
                  width: 300,
                  height: 80,
                ),
              );
            },
            useOcr: true,
            scanWindow: Rect.fromCenter(
              center: MediaQuery.sizeOf(context).center(const Offset(0, -100)),
              width: 100,
              height: 100,
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: const Color.fromRGBO(0, 0, 0, 0.45),
              child: Text(
                _lastText ?? 'Point camera at text',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
