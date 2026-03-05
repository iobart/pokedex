import 'package:dio/dio.dart';

class PokedexApi {
  final Dio _dio;

  PokedexApi({Dio? dio}) : _dio = dio ?? Dio(BaseOptions(baseUrl: 'https://pokeapi.co/api/v2/')) {
    _dio.options.connectTimeout = const Duration(seconds: 10);
    _dio.options.receiveTimeout = const Duration(seconds: 10);
    // Optional: add interceptors for logging
    _dio.interceptors.add(LogInterceptor(requestBody: false, responseBody: false));
  }

  Future<Response> fetchPokemonList({int offset = 0, int limit = 20}) async {
    return _dio.get('pokemon', queryParameters: {'offset': offset, 'limit': limit});
  }

  Future<Response> fetchPokemonDetail(String nameOrId) async {
    return _dio.get('pokemon/$nameOrId');
  }

  Future<Response> fetchPokemonSpecies(String nameOrId) async {
    return _dio.get('pokemon-species/$nameOrId');
  }
}

