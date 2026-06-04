import 'package:flutter_test/flutter_test.dart';

import 'package:my_app/shared/utils/base_view_model.dart';

class _Vm extends BaseViewModel {
  void poke() => notifyListeners();
}

void main() {
  group('BaseViewModel disposed guard', () {
    test('notifyListeners after dispose is a no-op (no throw)', () {
      final vm = _Vm();
      var fired = 0;
      vm.addListener(() => fired++);

      vm.poke();
      expect(fired, 1);

      vm.dispose();
      // Simulates a late async callback firing after the route was popped.
      expect(vm.disposed, isTrue);
      expect(vm.poke, returnsNormally);
      expect(fired, 1); // listener was removed by dispose; never re-fired
    });

    test('disposed defaults to false on a live VM', () {
      expect(_Vm().disposed, isFalse);
    });
  });
}
