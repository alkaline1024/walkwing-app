import 'package:flutter_test/flutter_test.dart';
import 'package:walkwing/counter/counter.dart';

void main() {
  group('CounterController', () {
    late CounterController controller;

    setUp(() {
      controller = CounterController();
    });

    test('initial count is 0', () {
      expect(controller.count.value, equals(0));
    });

    test('increment increases count by 1', () {
      controller.increment();
      expect(controller.count.value, equals(1));
    });

    test('decrement decreases count by 1', () {
      controller.decrement();
      expect(controller.count.value, equals(-1));
    });
  });
}
