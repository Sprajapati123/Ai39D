import 'package:flutter_test/flutter_test.dart';

import '../lib/calculator.dart';

void main() {
  //GIVEN
  //WHEN
  //THEN
  group("Test case for calculation", (){
    test("GIVEN TWO NUMBER WHEN ADD, THEN RETURNS SUM OF TWO NUMBER ", (){
      final calculator = Calculator();

      int result = calculator.add(10, 5);

      expect(result, 15);
    });
  });

}