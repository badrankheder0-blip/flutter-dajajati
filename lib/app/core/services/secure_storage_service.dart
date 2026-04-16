import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// A service that handles secure storage of sensitive data such as access tokens.
class SecureStorageService {
  // Key used to store and retrieve the access token.
  static const _keyAccessToken = 'access-token';
  static const _keyRefreshToken = 'refresh-token';

  // The secure storage instance (initialized in the constructor).
  late final FlutterSecureStorage _storage;

  /// Constructor initializes secure storage with platform-specific options.
  SecureStorageService() {
    _storage = FlutterSecureStorage(
      aOptions: _getAndroidOptions(),
      iOptions: _getIOSOptions(),
    );
  }

  /// Returns Android-specific options for secure storage.
  /// Enables use of EncryptedSharedPreferences on Android for additional security.
  AndroidOptions _getAndroidOptions() => const AndroidOptions();

  /// Returns iOS-specific options for secure storage.
  /// Ensures the keychain data is accessible only after the first device unlock.
  IOSOptions _getIOSOptions() =>
      const IOSOptions(accessibility: KeychainAccessibility.first_unlock);

  /// Retrieves the stored access token, or null if not set.
  Future<String?> getAccessToken() => _storage.read(key: _keyAccessToken);

  Future<String?> getRefreshToken() => _storage.read(key: _keyRefreshToken);

  /// Saves the provided access token securely.
  Future<void> setAccessToken(String accessToken) =>
      _storage.write(key: _keyAccessToken, value: accessToken);

  Future<void> setRefreshToken(String accessToken) =>
      _storage.write(key: _keyRefreshToken, value: accessToken);

  /// Deletes the stored access token from secure storage.
  Future<void> deleteAccessToken() => _storage.delete(key: _keyAccessToken);

  Future<void> deleteRefreshToken() => _storage.delete(key: _keyRefreshToken);
}
