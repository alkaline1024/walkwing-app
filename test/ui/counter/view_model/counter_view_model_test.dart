import 'package:flutter_test/flutter_test.dart';
import 'package:walkwing/ui/counter/view_model/counter_view_model.dart';

void main() {
  group('CounterViewModel', () {
    late CounterViewModel viewModel;

    setUp(() {
      viewModel = CounterViewModel();
    });

    test('initial count is 0', () {
      expect(viewModel.count.value, equals(0));
    });

    test('increment increases count by 1', () {
      viewModel.increment();
      expect(viewModel.count.value, equals(1));
    });

    test('decrement decreases count by 1', () {
      viewModel.decrement();
      expect(viewModel.count.value, equals(-1));
    });
  });
}
