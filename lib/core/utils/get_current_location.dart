import 'package:latlong2/latlong.dart';
import 'package:location/location.dart';

Future<LatLng> getCurrentLocation() async {
  Location location = Location();
  LocationData userLocation = await location.getLocation();
  return LatLng(userLocation.latitude!, userLocation.longitude!);
}
