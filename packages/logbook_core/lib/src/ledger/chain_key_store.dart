abstract interface class ChainKeyStore {
  /// Khóa HMAC của đầu chuỗi, hoặc null khi kho khóa không dùng được.
  Future<List<int>?> loadOrCreate();
}
