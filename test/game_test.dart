import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_badminton/oyun_badminton.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(tuytopConfig.title.length, 33);
    expect(tuytopConfig.tagline.length, 33);
    for (final s in tuytopConfig.tutorial) {
      expect(s.text.length, 33);
    }
  });

  test('bölümler üretilir ve bot tarafından geçilir', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(tuytopRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: tuytopId, optionalMechanics: tuytopRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(tuytopRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
