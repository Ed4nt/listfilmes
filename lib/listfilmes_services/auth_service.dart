import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:dio/dio.dart';

final FlutterSecureStorage apiKey = FlutterSecureStorage();

BaseOptions options = BaseOptions(
  baseUrl: 'https://api.themoviedb.org/3',
  headers: {
    'Authorization': 'Bearer ${dotenv.get('api_key')}',
    'accept': 'application/json'
  },
);
