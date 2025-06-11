import 'package:flutter_test/flutter_test.dart';
import 'package:walkwing/app/controllers/counter_controller.dart';

void main() {
  group('CounterViewModel', () {
    late CounterController counterController;

    setUp(() {
      counterController = CounterController();
    });

    test('initial count is 0', () {
      expect(counterController.count.value, equals(0));
    });

    test('increment increases count by 1', () {
      counterController.increment();
      expect(counterController.count.value, equals(1));
    });

    test('decrement decreases count by 1', () {
      counterController.decrement();
      expect(counterController.count.value, equals(-1));
    });
  });
}
