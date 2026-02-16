import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class ColorController extends GetxController {
  // Observable variables for Gradient Mode
  var isGradient = false.obs;
  var activeColorIndex = 0.obs; // 0 for Color 1, 1 for Color 2

  // Color 1 (Start / Solid)
  var red1 = 0.obs;
  var green1 = 0.obs;
  var blue1 = 0.obs;

  // Color 2 (End) - Initialize with a different color for visibility
  var red2 = 255.obs;
  var green2 = 255.obs;
  var blue2 = 255.obs;

  // Computed properties for Colors
  Color get color1 => Color.fromRGBO(red1.value, green1.value, blue1.value, 1);
  Color get color2 => Color.fromRGBO(red2.value, green2.value, blue2.value, 1);

  // Active Color Getters (for Sliders)
  RxInt get activeRed =>
      (!isGradient.value || activeColorIndex.value == 0) ? red1 : red2;
  RxInt get activeGreen =>
      (!isGradient.value || activeColorIndex.value == 0) ? green1 : green2;
  RxInt get activeBlue =>
      (!isGradient.value || activeColorIndex.value == 0) ? blue1 : blue2;

  // Display Color (Solid)
  Color get solidColor => color1;

  // Gradient
  LinearGradient get gradient => LinearGradient(
    colors: [color1, color2],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Hex Code for the *active* color
  String get activeHexCode {
    int r = activeRed.value;
    int g = activeGreen.value;
    int b = activeBlue.value;
    return '#${r.toRadixString(16).padLeft(2, '0')}'
            '${g.toRadixString(16).padLeft(2, '0')}'
            '${b.toRadixString(16).padLeft(2, '0')}'
        .toUpperCase();
  }

  // CSS Gradient Code
  String get cssGradientCode {
    return 'linear-gradient(to bottom right, ${colorToHex(color1)}, ${colorToHex(color2)});';
  }

  String colorToHex(Color c) {
    return '#${c.red.toRadixString(16).padLeft(2, '0')}'
            '${c.green.toRadixString(16).padLeft(2, '0')}'
            '${c.blue.toRadixString(16).padLeft(2, '0')}'
        .toUpperCase();
  }

  // Copy Active Hex
  void copyHexToClipboard() {
    Clipboard.setData(ClipboardData(text: activeHexCode));
    _showSnackbar(
      'Copied Hex',
      'Color code $activeHexCode copied to clipboard',
    );
  }

  // Copy CSS Gradient
  void copyGradientToClipboard() {
    Clipboard.setData(ClipboardData(text: cssGradientCode));
    _showSnackbar('Copied CSS', 'Gradient CSS copied to clipboard');
  }

  void _showSnackbar(String title, String message) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.black87,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 2),
      icon: const Icon(Icons.check, color: Colors.green),
    );
  }
}
