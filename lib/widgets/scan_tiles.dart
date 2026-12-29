import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_scan/models/scan_model.dart';
import 'package:qr_scan/providers/scan_list_provider.dart';
import 'package:qr_scan/utils/utils.dart';

class ScanTiles extends StatelessWidget {
  final String tipus;

  const ScanTiles({Key? key, required this.tipus}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final scanListProvider = Provider.of<ScanListProvider>(context);
    List<ScanModel> scans = scanListProvider.scans;
    return ListView.builder(
      itemCount: scans.length,
      itemBuilder: (
        (_, index) => Dismissible(
          key: UniqueKey(),
          child: ListTile(
            leading: Icon(tipus == "http" ? Icons.home_outlined : Icons.map_outlined),
            title: Text(scans[index].valor),
            subtitle: Text(scans[index].id.toString()),
            trailing: const Icon(
              Icons.keyboard_arrow_right,
              color: Colors.grey,
            ),
            onTap: (){
              launchURL(context, scans[index]);
            },
          ),
          background: Container(
            color: Colors.red,
            child: const Padding(
              padding: EdgeInsets.all(8),
              child: Align(child: Icon(Icons.delete_forever))
            ),
            alignment: Alignment.centerRight,
          ),
          onDismissed: (_) {
            scanListProvider.esborraPerId(scans[index].id!);
            scans = scanListProvider.scans;
          }
        )
      ),
    );
  }
}