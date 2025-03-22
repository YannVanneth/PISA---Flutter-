import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

/*

   HOW TO USE?

   Example :

      #1

        PisaServer server = PisaServer();
        server.dio.get("${PisaServer().baseurl}/endpoint");
        server.dio.post("/endpoint");

      #2
        PisaServer().dio.get("/endpoint");

* */

class PisaServer {
  late Dio _dio;

  Dio get dio {
    _init();
    return _dio;
  }

  String get googleAndroidClientID {
    return _googleAndroidClientID;
  }

  String get serverClientID {
    return _serverClientID;
  }

  String get baseURL {
    return _baseURL;
  }

  void _init() {
    _dio = Dio(
      BaseOptions(
        baseUrl: _baseURL,
        headers: {'Content-type': 'application/json'},
        responseType: ResponseType.json,
      ),
    );
  }

  final String _baseURL =
      dotenv.env['API_URL'] ?? 'https://sheep-big-generally.ngrok-free.app/api';
  // final String _baseURL = "https://10.0.2.2:8000/api";
  final String _googleAndroidClientID = dotenv.env['GOOGLE_CLIENT'] ??
      "131856609178-og931k22pckq207ispv595311ci5k527.apps.googleusercontent.com";
  final String _serverClientID = dotenv.env['SERVER_CLIENT'] ??
      "131856609178-2frfm5thrdbkm7p3u37jkbmhof5854o0.apps.googleusercontent.com";

  // Check internet Connectivity
  void checkInternetConnection() {}
}
