import 'package:flutter/material.dart';
import 'package:qr_scan/screens/qr_scan_screen.dart';

class ScanButton extends StatelessWidget {
  const ScanButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      elevation: 0,
      child: const Icon(
        Icons.filter_center_focus,
      ),
      onPressed: () {
        // He hagut d'emprar una altra dependencia.
        // flutter_barcode_scanner estaba obsolet i no deixaba compilar.
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (context) => const QRScanScreen()
          )
        );
      },
    );
  }
}
