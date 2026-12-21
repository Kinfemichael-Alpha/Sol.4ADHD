abstract interface class PhotoPathPicker {
  Future<String?> pick();
}

class NoopPhotoPathPicker implements PhotoPathPicker {
  const NoopPhotoPathPicker();

  @override
  Future<String?> pick() async => null;
}
