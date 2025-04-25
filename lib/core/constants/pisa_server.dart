import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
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
  static Dio? _dio;
  static String token = '';

  Dio get dio {
    if (_dio == null) {
      initDio();
    }
    return _dio!;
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

  Future<void> loadToken() async {
    final storage = FlutterSecureStorage(
      aOptions: AndroidOptions(encryptedSharedPreferences: true),
    );
    token = await storage.read(key: 'TOKEN') ?? '';

    print("LOADED TOKEN : $token");

    await interceptor();
  }

  // Future<String> tokenValue() async {
  //   if (token.isEmpty) {
  //     final storage = FlutterSecureStorage(
  //       aOptions: AndroidOptions(encryptedSharedPreferences: true),
  //     );
  //
  //     token = await storage.read(key: 'TOKEN') ?? '';
  //   }
  //   return token;
  // }

  Future<void> saveToken(String newToken) async {
    final storage = FlutterSecureStorage(
      aOptions: AndroidOptions(encryptedSharedPreferences: true),
    );

    token = newToken;

    await storage.write(key: 'TOKEN', value: token);

    await interceptor();
  }

  Future<void> interceptor() async {
    _dio?.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          if (token.isNotEmpty) {
            options.headers['Authorization'] = "Bearer $token";
          }

          return handler.next(options); //continue
        },
        onResponse: (response, handler) {
          // Do something with response data

          return handler.next(response); // continue
        },
        onError: (DioError e, handler) {
          // Handle errors
          if (e.response?.statusCode == 401) {
            // Handle unauthorized error
            print("Unauthorized: ${e.message}");
          } else if (e.response?.statusCode == 500) {
            // Handle server error
            print("Server Error: ${e.message}");
          } else {
            // Handle other errors
            print("Error: ${e.message}");
          }
          return handler.next(e); //continue
        },
      ),
    );
  }

  Future<void> initDio() async {
    _dio = Dio(
      BaseOptions(
        baseUrl: _baseURL,
        headers: {
          'Content-type': 'application/json',
        },
        responseType: ResponseType.json,
      ),
    );
  }

  final String _baseURL =
      dotenv.env['API_URL'] ?? 'https://sheep-big-generally.ngrok-free.app/api';
  // final String _baseURL = "http://10.0.2.2:8000/api";
  final String _googleAndroidClientID = dotenv.env['GOOGLE_CLIENT'] ??
      "131856609178-og931k22pckq207ispv595311ci5k527.apps.googleusercontent.com";
  final String _serverClientID = dotenv.env['SERVER_CLIENT'] ??
      "131856609178-2frfm5thrdbkm7p3u37jkbmhof5854o0.apps.googleusercontent.com";

  final String pusherAPIKey =
      dotenv.env['PUSHER_API_KEY'] ?? 'd1348228f74d0d8f528d';
  final String cluster = dotenv.env['PUSHER_CLUSTER'] ?? 'ap1';
  // Check internet Connectivity
  void checkInternetConnection() {}
}
