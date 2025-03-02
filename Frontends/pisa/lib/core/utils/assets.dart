enum FileTypes {
  png('png'),
  jpg('jpg'),
  gif('gif'),
  font("fonts"),
  icon('icons');

  final String type;

  const FileTypes(this.type);
}

class AssetsHelper {
  AssetsHelper._();
  static String _path = "assets/images/";

  static String addAsset(
      {required FileTypes fileTypes, required String filename}) {
    return _path += "${fileTypes.toString().split('.').last}/$filename";
  }
}
