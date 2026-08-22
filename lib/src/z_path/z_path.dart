import 'package:zodart/zodart.dart';

// TODO(zzu): provide into zodart...
extension ZPathItemExt on ZPathItem {
  String get pathStr => switch (this) {
    ZIndex(:final index) => index.toString(),
    ZProperty(:final property) => property,
  };
}
