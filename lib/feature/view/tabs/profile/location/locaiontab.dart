import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:whats_app/core/constant/appcolor.dart';
import 'package:whats_app/feature/view/tabs/profile/location/locationmanager.dart';

class Locaiontab extends StatefulWidget {
  const Locaiontab({super.key});

  @override
  State<Locaiontab> createState() => _LocaiontabState();
}

class _LocaiontabState extends State<Locaiontab> {
  GoogleMapController? googlemapcontroller;
  StreamSubscription? stremsubscription;
  mylocationmanager locationmanager = mylocationmanager();
  //markers
  Set<Marker> markers = {
    Marker(
      markerId: MarkerId('almaraia'),
      position: LatLng(31.271876, 30.7912139),
    ),
  };
  // camera position
  CameraPosition almaraiacameraposition = CameraPosition(
    target: LatLng(31.271876, 30.7912139),
    zoom: 15,
  );
  @override
  void initState() {
    super.initState();
    trackuserlocation();
  }

  @override
  Widget build(BuildContext context) {
    locationmanager.mylocation.changeSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10,
      interval: 2000,
    );
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Appcolor.greencolor,
        title: Text('Location'),
        centerTitle: true,
        // leading: SharedAppData(child: trackuserlocation()),
      ),
      body: GoogleMap(
        myLocationButtonEnabled: true,
        onMapCreated: (GoogleMapController controller) {
          googlemapcontroller = controller;
        },
        markers: markers,
        mapType: MapType.satellite,
        initialCameraPosition: almaraiacameraposition,
      ),
    );
  }

  trackuserlocation() async {
    final locationdata = await locationmanager.getuserlocation();
    // print(locationdata?.longitude ?? 0);
    // print(locationdata?.altitude ?? 0);
    stremsubscription = locationmanager.updateuserlocation().listen((
      newlocation,
    ) {
      // print(newlocation.longitude ?? 0);
      // print(newlocation.altitude ?? 0);

      Marker usermarker = Marker(
        markerId: MarkerId('user'),
        position: LatLng(newlocation.latitude ?? 0, newlocation.longitude ?? 0),
      );
      markers.add(usermarker);
      googlemapcontroller?.animateCamera(
        CameraUpdate.newLatLng(
          LatLng(newlocation.latitude ?? 0, newlocation.longitude ?? 0),
        ),
      );
      setState(() {});
    });
  }

  @override
  void dispose() {
    stremsubscription?.cancel();
    super.dispose();
  }
}

//AIzaSyAVy2nQF9s6AUX7wby1m28_z1Ug_UdYIBs
