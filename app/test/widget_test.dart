import 'package:flutter_test/flutter_test.dart';
import 'package:vial_dilution_bench/main.dart';

void main() {
  test('computeBench computes concentration and aliquots', () {
    final r = computeBench(10, 2, 250, 1000);
    expect(r.mgPerMl, 5.0);
    expect(r.fullAliquots, 8);
    expect(r.remainderUl, 0.0);
    expect(r.molarityUm, 5000.0);
  });
}
