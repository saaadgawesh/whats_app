import 'package:flutter/material.dart';
import 'package:whats_app/core/Reusablewidget/settingRow.dart';
import 'package:whats_app/core/constant/appcolor.dart';
import 'package:whats_app/feature/repository/data/remote/firebase/firebasefunctions.dart';
import 'package:whats_app/feature/view/tabs/presentationscreen/signin.dart';
import 'package:whats_app/feature/view/tabs/profile/location/locaiontab.dart';
import 'package:whats_app/feature/view/tabs/profile/payment/paymenttab.dart';

class profile extends StatelessWidget {
  const profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Appcolor.greencolor,
        title: Text('Profile', style: TextStyle(fontSize: 25)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          // crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 85,
              decoration: BoxDecoration(
                color: Appcolor.whitecolor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundImage: AssetImage('assets/1.jpg'),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [Text('welcome in your page'), Text('saad')],
                  ),
                  Icon(Icons.abc),
                ],
              ),
            ),
            SizedBox(height: 10),
            GestureDetector(
              onTap: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (context) => Locaiontab()));
              },
              child: Settingitem(
                text: 'Location and GoogleMaps',
                child: Icon(Icons.place, size: 30, color: Appcolor.redcolor),
              ),
            ),

            SizedBox(height: 10),
            Settingitem(
              text: 'log out',
              child: IconButton(
                onPressed: () {
                  Firebasefunctions.logout().then((_) {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (context) => Login()),
                    );
                  });
                },
                icon: const Icon(
                  Icons.login_outlined,
                  size: 30,
                  color: Appcolor.redcolor,
                ),
              ),
            ),
            SizedBox(height: 10),
            GestureDetector(
              onTap: () {
                // Navigator.of(
                //   context,
                // ).push(MaterialPageRoute(builder: (context) => Qrscaner()));
              },
              child: Settingitem(
                text: 'qr code scaner',
                child: Icon(
                  Icons.qr_code_2,
                  size: 30,
                  color: Appcolor.greencolor,
                ),
              ),
            ),

            SizedBox(height: 10),
            GestureDetector(
              onTap: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (context) => Paymenttab()));
              },
              child: Settingitem(
                text: 'payment',
                child: Icon(
                  Icons.payment,
                  size: 30,
                  color: Appcolor.greencolor,
                ),
              ),
            ),
            SizedBox(height: 10),
            Settingitem(
              text: 'chat',
              child: Image.asset('assets/setting/4.png'),
            ),

            SizedBox(height: 10),
            Settingitem(
              text: 'Notifications',
              child: Image.asset('assets/setting/5.png'),
            ),

            SizedBox(height: 10),
            Settingitem(
              text: 'Data and Storage Usage',
              child: Image.asset('assets/setting/6.png'),
            ),

            SizedBox(height: 10),
            Settingitem(
              text: 'Help',
              child: Image.asset('assets/setting/7.png'),
            ),

            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
