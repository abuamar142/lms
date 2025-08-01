import 'dart:developer' as developer;

class AppLogger {
  static const String _appName = 'LMS';

  /// Log general information
  static void info(String message) {
    developer.log('ℹ️ $message', name: _appName);
  }

  /// Log warnings
  static void warning(String message) {
    developer.log('⚠️ $message', name: _appName, level: 900);
  }

  /// Log errors
  static void error(String message, [Object? error]) {
    developer.log('❌ $message', name: _appName, level: 1000, error: error);
  }

  /// Log material operations
  static void material(String message) {
    developer.log('📚 $message', name: '$_appName.Material');
  }

  /// Log asset operations
  static void asset(String message) {
    developer.log('📁 $message', name: '$_appName.Asset');
  }

  /// Log cache operations
  static void cache(String message) {
    developer.log('� $message', name: '$_appName.Cache');
  }

  /// Log performance with execution time
  static Future<T> logAsync<T>(
    String operation,
    Future<T> Function() function,
  ) async {
    final stopwatch = Stopwatch()..start();
    info('🚀 Starting: $operation');

    try {
      final result = await function();
      info('✅ Completed: $operation (${stopwatch.elapsedMilliseconds}ms)');
      return result;
    } catch (e) {
      error('💥 Failed: $operation', e);
      rethrow;
    } finally {
      stopwatch.stop();
    }
  }
}
