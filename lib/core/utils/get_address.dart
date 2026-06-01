import 'package:dio/dio.dart';

Future<String> getAddressFromNominatim(
  double lat,
  double lon, {
  String language = 'en',
}) async {
  final dio = Dio();
  final url =
      'https://nominatim.openstreetmap.org/reverse?format=jsonv2&lat=$lat&lon=$lon&accept-language=$language';

  try {
    final response = await dio.get(
      url,
      options: Options(headers: {'User-Agent': 'FlutterApp'}),
    );

    if (response.statusCode == 200 && response.data != null) {
      final data = response.data;

      String? road = data['address']?['road'];
      String? town = data['address']?['town'];
      String? displayName = data['display_name'];

      String address = '${road ?? ''}, ${town ?? ''}';
      if (address.contains('null') || address.trim().isEmpty) {
        return displayName ?? 'Unknown location';
      } else {
        return address;
      }
    } else {
      return 'Failed to get address';
    }
  } on DioException catch (e) {
    return 'Dio error: ${e.message}';
  } catch (e) {
    return 'Error: $e';
  }
}
