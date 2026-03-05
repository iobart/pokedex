class AssetKey {
  AssetKey._();

  static const String _base = 'assets/';

  static const String loaderImage = '${_base}Loader.png';
  static const String fireImage = '${_base}fire.png';
  static const String plantaImage = '${_base}planta.png';
  static const String poisonImage = '${_base}posion.png';
  static const String pescadoImage = '${_base}pescado.png';
  static const String pelucheImage = '${_base}peluche.png';
  static const String onboarding1Image = '${_base}onboarn1.png';
  static const String onboarding2Image = '${_base}onboar2.png';
}

class AppAssets {
  AppAssets._();

  static const String basePath = 'assets/';
  static const String loaderImage = AssetKey.loaderImage;
  static const String fireImage = AssetKey.fireImage;
  static const String plantaImage = AssetKey.plantaImage;
  static const String poisonImage = AssetKey.poisonImage;
  static const String pescadoImage = AssetKey.pescadoImage;
  static const String onboarding1Image = AssetKey.onboarding1Image;
  static const String onboarding2Image = AssetKey.onboarding2Image;
}

class AppConfig {
  AppConfig._();

  static const String baseUrl = 'https://pokeapi.co/api/v2/';
  static const int connectionTimeout = 10;
  static const int receiveTimeout = 10;

  static const int defaultLimit = 20;
  static const int defaultOffset = 0;
  static const int batchSize = 5;

  static const double defaultBorderRadius = 12;
  static const double cardBorderRadius = 16;
  static const double defaultPadding = 16;
  static const double defaultMargin = 14;

  static const int shortAnimationDuration = 200;
  static const int mediumAnimationDuration = 400;
  static const int longAnimationDuration = 600;
}
