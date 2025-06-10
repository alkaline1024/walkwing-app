import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mocktail/mocktail.dart';

import 'package:walkwing/counter/counter.dart';

import '../../helpers/helpers.dart';

class MockCounterController extends GetxController
    with Mock
    implements CounterController {
  @override
  final count = RxInt(0);
}

void main() {
  group('CounterPage', () {
    testWidgets('renders CounterView', (tester) async {
      await tester
          .pumpApp(const CounterPage()); // This initializes the controller
      expect(find.byType(CounterView), findsOneWidget);
    });
  });

  group('CounterView', () {
    late MockCounterController controller;

    setUp(() {
      controller = MockCounterController();
    });

    tearDown(Get.reset);

    testWidgets('renders current count', (tester) async {
      const count = 42;
      controller.count.value = count;

      await tester.pumpApp(CounterView(controller: controller));
      expect(find.text('$count'), findsOneWidget);
    });

    testWidgets('calls increment when increment button is tapped',
        (tester) async {
      await tester.pumpApp(CounterView(controller: controller));

      await tester.tap(find.byIcon(Icons.add));
      verify(() => controller.increment()).called(1);
    });

    testWidgets('calls decrement when decrement button is tapped',
        (tester) async {
      await tester.pumpApp(CounterView(controller: controller));

      await tester.tap(find.byIcon(Icons.remove));
      verify(() => controller.decrement()).called(1);
    });
  });
}
