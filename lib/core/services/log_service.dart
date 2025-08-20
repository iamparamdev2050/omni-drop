import 'package:logger/logger.dart';

class AppLogPrinter extends LogPrinter {
  final bool includeTime;
  AppLogPrinter({this.includeTime = true});
  @override
  List<String> log(LogEvent event) {
    final emoji = _getEmoji(event.level);
    final time = includeTime ? DateTime.now().toString().split('.')[0] : '';
    final prefix = time.isNotEmpty ? '$time: ' : '';

    return ['$prefix$emoji ${event.message}'];
  }

  String _getEmoji(Level level) {
    switch (level) {
      case Level.trace:
        return '📝';
      case Level.debug:
        return '🔍';
      case Level.info:
        return '💡';
      case Level.warning:
        return '⚠️';
      case Level.error:
        return '⛔';
      case Level.fatal:
        return '❗';
      default:
        return '📋';
    }
  }
}

class LogService {
  static final LogService _instance = LogService._internal();
  late final Logger logger;

  LogService._internal() {
    logger = Logger(
      printer: AppLogPrinter(
        includeTime: true,
      ),
    );
  }

  factory LogService() {
    return _instance;
  }
}
