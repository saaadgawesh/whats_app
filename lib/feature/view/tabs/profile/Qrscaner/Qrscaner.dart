// import 'package:flutter/material.dart';
// import 'package:whats_app/feature/view/tabs/profile/Qrscaner/qrscanermanager.dart';

// class Qrscaner extends StatelessWidget {
//   const Qrscaner({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Qrscaner'), centerTitle: true),
//       body: Padding(
//         padding: const EdgeInsets.only(right: 20, left: 20),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           crossAxisAlignment: CrossAxisAlignment.stretch,

//           children: [
//             ElevatedButton(onPressed: () {
//               Qrscanermanager.scanQrCode();
//             }, child: Text('Scan QR Code')),
//             SizedBox(height: 15),
//             ElevatedButton(onPressed: () {
//               Qrscanermanager.showQrCode();
//             }, child: Text('Show QR Code')),
//           ],
//         ),
//       ),
//     );
//   }
// }
