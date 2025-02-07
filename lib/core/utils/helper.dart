import 'package:intl/intl.dart';

class Helper {
  static String get todayDate =>
      DateFormat('dd-MM-yyyy').format(DateTime.now());
  static String get currentTime => DateFormat('hh:mm a').format(DateTime.now());
}
