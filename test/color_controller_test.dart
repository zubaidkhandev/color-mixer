import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:color_mixer/controllers/color_controller.dart';

void main() {
  test(
    'Solid mode slider should control color1 even if previously on color2 in gradient mode',
    () {
      final controller = ColorController();

      // Initial State: Solid Mode, Active Color 1
      expect(controller.isGradient.value, false);
      expect(controller.activeColorIndex.value, 0);
      expect(controller.activeRed, controller.red1);

      // Switch to Gradient Mode
      controller.isGradient.value = true;

      // Select Second Color
      controller.activeColorIndex.value = 1;
      expect(controller.activeRed, controller.red2); // Should control color 2

      // Switch back to Solid Mode
      controller.isGradient.value = false;

      // CRITICAL CHECK: Even though activeColorIndex is still 1 (we didn't reset it explicitly),
      // the sliders must control color 1 because we are in Solid Mode.
      expect(controller.activeRed, controller.red1);

      // Change value and verify color1 updates
      controller.activeRed.value = 123;
      expect(controller.red1.value, 123);
      expect(controller.red2.value, 255); // Should remain unchanged
    },
  );
}
