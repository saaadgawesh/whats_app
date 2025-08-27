// import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';

// class Qrscanermanager {
//   static scanQrCode() async {
//     try {
//       String qrCode = await FlutterBarcodeScanner.scanBarcode(
//         '#ff6666', // scanning line color
//         'Cancel', // cancel button text
//         true, // show flash icon
//         ScanMode.QR, // scan mode
//       );
//       return qrCode;
//     } catch (e) {
//       print("Error scanning QR Code: $e");
//       return null;
//     }
//   }

//   static Future<String?> showQrCode() async {
//     String? qrCode = await scanQrCode();
//     if (qrCode != null) {
//       print("Scanned QR Code: $qrCode");
//     }
//   }
// }
