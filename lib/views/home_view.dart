import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/color_controller.dart';
import '../widgets/custom_slider.dart';

class HomeView extends StatelessWidget {
  final ColorController controller = Get.put(ColorController());

  HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Color Mixer Pro',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
          child: Column(
            children: [
              // Mode Toggle
              Obx(
                () => Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildModeButton(
                        title: 'Solid',
                        isSelected: !controller.isGradient.value,
                        onTap: () => controller.isGradient.value = false,
                      ),
                      _buildModeButton(
                        title: 'Gradient',
                        isSelected: controller.isGradient.value,
                        onTap: () => controller.isGradient.value = true,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Color Preview
              Obx(
                () => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: double.infinity,
                  height: 220,
                  decoration: BoxDecoration(
                    color: controller.isGradient.value
                        ? null
                        : controller.solidColor,
                    gradient: controller.isGradient.value
                        ? controller.gradient
                        : null,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Gradient Controls (Color Selection)
              Obx(
                () => AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: controller.isGradient.value
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildColorSelector(
                              label: 'Start Color',
                              color: controller.color1,
                              isSelected:
                                  controller.activeColorIndex.value == 0,
                              onTap: () =>
                                  controller.activeColorIndex.value = 0,
                            ),
                            const SizedBox(width: 40),
                            _buildColorSelector(
                              label: 'End Color',
                              color: controller.color2,
                              isSelected:
                                  controller.activeColorIndex.value == 1,
                              onTap: () =>
                                  controller.activeColorIndex.value = 1,
                            ),
                          ],
                        )
                      : const SizedBox.shrink(),
                ),
              ),

              const SizedBox(height: 30),

              // Hex Code & Copy Actions
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Obx(
                      () => Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'HEX CODE',
                                style: TextStyle(
                                  color: Colors.grey[500],
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.2,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                controller.activeHexCode,
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 1,
                                  fontFamily: 'Courier',
                                ),
                              ),
                            ],
                          ),
                          IconButton(
                            onPressed: controller.copyHexToClipboard,
                            icon: const Icon(Icons.copy),
                            tooltip: 'Copy Hex',
                          ),
                        ],
                      ),
                    ),
                    Obx(
                      () => controller.isGradient.value
                          ? Column(
                              children: [
                                const Divider(height: 30),
                                InkWell(
                                  onTap: controller.copyGradientToClipboard,
                                  borderRadius: BorderRadius.circular(10),
                                  child: Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 12,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Center(
                                      child: Text(
                                        'COPY CSS GRADIENT',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 1,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Sliders
              Container(
                padding: const EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Obx(
                      () => CustomSlider(
                        label: 'Red',
                        value: controller.activeRed.value,
                        activeColor: Colors.redAccent,
                        onChanged: (val) =>
                            controller.activeRed.value = val.toInt(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Obx(
                      () => CustomSlider(
                        label: 'Green',
                        value: controller.activeGreen.value,
                        activeColor: Colors.greenAccent,
                        onChanged: (val) =>
                            controller.activeGreen.value = val.toInt(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Obx(
                      () => CustomSlider(
                        label: 'Blue',
                        value: controller.activeBlue.value,
                        activeColor: Colors.blueAccent,
                        onChanged: (val) =>
                            controller.activeBlue.value = val.toInt(),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildModeButton({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ]
              : [],
        ),
        child: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.black : Colors.grey[600],
          ),
        ),
      ),
    );
  }

  Widget _buildColorSelector({
    required String label,
    required Color color,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? Colors.black : Colors.grey[300]!,
                width: isSelected ? 3 : 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.4),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              color: isSelected ? Colors.black : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
