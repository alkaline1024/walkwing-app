import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';
import 'package:walkwing/ui/counter/view_model/counter_view_model.dart';
import 'package:walkwing/ui/counter/widgets/counter_view.dart';

import '../../../helpers/helpers.dart';

class MockCounterViewModel extends GetxController
    with Mock
    implements CounterViewModel {
  @override
  final count = RxInt(0);
}

void main() {
  group('CounterView', () {
    late MockCounterViewModel viewModel;

    setUp(() {
      viewModel = MockCounterViewModel();
    });

    testWidgets('renders current count', (tester) async {
      const count = 42;
      viewModel.count.value = count;
      await tester.pumpApp(CounterView(viewModel: viewModel));
      expect(find.text('$count'), findsOneWidget);
    });

    testWidgets('calls increment when increment button is tapped',
        (tester) async {
      await tester.pumpApp(CounterView(viewModel: viewModel));
      await tester.tap(find.byIcon(Icons.add));
      verify(() => viewModel.increment()).called(1);
    });

    testWidgets('calls decrement when decrement button is tapped',
        (tester) async {
      await tester.pumpApp(CounterView(viewModel: viewModel));
      await tester.tap(find.byIcon(Icons.remove));
      verify(() => viewModel.decrement()).called(1);
    });
  });
}
