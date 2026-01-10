// import 'package:flutter/material.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:get/get.dart';
// import 'package:mocktail/mocktail.dart';
// import 'package:walkwing/app/controllers/counter_controller.dart';
// import 'package:walkwing/app/ui/pages/counter/page.dart';

// import '../../../helpers/helpers.dart';

// class MockCounterPageModel extends GetxController
//     with Mock
//     implements CounterController {
//   @override
//   final count = RxInt(0);
// }

// void main() {
//   group('CounterPage', () {
//     late MockCounterPageModel counterController;

//     setUp(() {
//       counterController = MockCounterPageModel();
//     });

//     testWidgets('renders current count', (tester) async {
//       const count = 42;
//       counterController.count.value = count;
//       await tester.pumpApp(const CounterPage());
//       expect(find.text('$count'), findsOneWidget);
//     });

//     testWidgets('calls increment when increment button is tapped',
//         (tester) async {
//       await tester.pumpApp(const CounterPage());
//       await tester.tap(find.byIcon(LucideIcons.plus));
//       verify(() => counterController.increment()).called(1);
//     });

//     testWidgets('calls decrement when decrement button is tapped',
//         (tester) async {
//       await tester.pumpApp(const CounterPage());
//       await tester.tap(find.byIcon(LucideIcons.minus));
//       verify(() => counterController.decrement()).called(1);
//     });
//   });
// }
