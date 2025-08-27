import 'package:location/location.dart';

class mylocationmanager {
  Location mylocation = Location();

  Future<bool> locationpermission() async {
    return (await mylocation.hasPermission()) == PermissionStatus.granted;
  }

  Future<bool> requestpermission() async {
    return (await mylocation.requestPermission()) == PermissionStatus.granted;
  }

  Future<bool> enableservise() async {
    return (await mylocation.serviceEnabled());
  }

  Future<bool> requestservise() async {
    return (await mylocation.requestService());
  }

  Future<LocationData?> getuserlocation() async {
    final permissionstatus = await requestpermission();
    final serviceenable = await requestservise();
    if (!permissionstatus || !serviceenable) {
      return null;
    }
    return mylocation.getLocation();
  }

  Stream<LocationData> updateuserlocation() {
    return mylocation.onLocationChanged;
  }
}
