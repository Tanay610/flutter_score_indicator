class NetworkConstants {
  static const String baseUrl = 
      'https://nd-assignment.azurewebsites.net/api/get-ranges';
  static const String bearerToken = 
      'eb3dae0a10614a7e719277e07e268b12aeb3af6d7a4655472608451b321f5a95';
  
  static const Duration timeoutDuration = Duration(seconds: 30);
  static const Duration retryDelay = Duration(seconds: 2);
  static const int maxRetryAttempts = 3;
}