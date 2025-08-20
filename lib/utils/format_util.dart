import 'package:intl/intl.dart';

timestampF(int timestamp) => DateTime.fromMillisecondsSinceEpoch(timestamp);

final DateFormat dateFormatter = DateFormat("yyyy/MM/dd");
final DateFormat timeFormatter = DateFormat("MM/dd hh:mm");