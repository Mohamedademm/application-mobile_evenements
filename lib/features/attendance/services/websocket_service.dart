import 'dart:async';

import '../../../shared/models/mock_models.dart';

class WebSocketService {
  final _controller = StreamController<AttendanceScan>.broadcast();

  Stream<AttendanceScan> get scans => _controller.stream;

  Future<void> connect(String eventId) async {
    for (final scan in MockData.scans) {
      _controller.add(scan);
    }
  }

  Future<void> disconnect() async {
    await _controller.close();
  }
}
