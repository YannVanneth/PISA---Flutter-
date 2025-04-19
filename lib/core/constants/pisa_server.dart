import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';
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
  static final PisaServer _instance = PisaServer._internal();
  PusherChannelsFlutter? _pusher;
  Dio? _dio;
  PusherEvents pusherEvents = PusherEvents(eventName: '', data: {});
  static String token = '';

  factory PisaServer() {
    return _instance;
  }

  Dio get dio {
    if (_dio == null) {
      initDio();
    }
    return _dio!;
  }

  PusherChannelsFlutter? get pusher {
    if (_pusher == null) {
      initPusher();
    }
    return _pusher;
  }

  PisaServer._internal();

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

  Future<void> initPusher() async {
    _pusher = PusherChannelsFlutter.getInstance();
    try {
      await _pusher!.init(
        apiKey: pusherAPIKey,
        cluster: cluster,
        useTLS: true,
        onError: (message, code, error) {
          print("Pusher Error: $message, Code: $code, Error: $error");
        },
        onEvent: (event) => pusherEvent(event),
      );
      await _pusher!.connect();
    } catch (e) {
      print("Pusher Initialization Failed: $e");
    }
  }

  void subscribe(
      String channelName, String eventName, Function(dynamic) callback) {
    _pusher?.subscribe(channelName: channelName);
  }

  void unsubscribe(String channelName) {
    _pusher?.unsubscribe(channelName: channelName);
  }

  void disconnect() {
    _pusher?.disconnect();
  }

  void pusherEvent(PusherEvent event) {
    final decoded = event.data;
    pusherEvents.data = decoded;
    pusherEvents.eventName = event.eventName;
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

class PusherService {
  static final PusherService _instance = PusherService._internal();
  PusherChannelsFlutter? _pusher;

  factory PusherService() {
    return _instance;
  }

  PusherService._internal();
}

class PusherEvents {
  late String eventName;
  late dynamic data;

  PusherEvents({required this.eventName, required this.data});

  PusherEvents.fromJson(Map<String, dynamic> json) {
    eventName = json['eventName'];
    data = json['data'];
  }
}
