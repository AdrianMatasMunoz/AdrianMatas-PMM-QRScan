import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';
import 'package:qr_scan/models/scan_model.dart';
import 'package:qr_scan/providers/scan_list_provider.dart';
import 'package:qr_scan/utils/utils.dart';

class QRScanScreen extends StatefulWidget {
  const QRScanScreen({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _QRScanState();
}

class _QRScanState extends State<QRScanScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          FloatingActionButton(
            onPressed: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back, color: Colors.black,),
          )
        ],
      ),
      body: MobileScanner(
        onDetect: (barcodes) {
          final Barcode qr = barcodes.barcodes.first;
          if(qr.rawValue != null) {
            final String nouScan = qr.rawValue!;
            print(nouScan);
            final scanListProvider = Provider.of<ScanListProvider>(context, listen: false);
            scanListProvider.nouScan(nouScan);
            Navigator.pop(context);
            launchURL(context, ScanModel(valor: nouScan));
          }
        },
      ),
    );
  }
}