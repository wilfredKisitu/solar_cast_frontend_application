import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:solarcast_frontend/Themes/text_style.dart';
import 'package:solarcast_frontend/common/button.dart';
import 'package:solarcast_frontend/common/circular_indicator.dart';
import 'package:solarcast_frontend/common/slider/slider.dart';
import 'package:solarcast_frontend/common/slider/slider_provider.dart';
import 'package:solarcast_frontend/modules/Forecast/paramater_provider.dart';

class ForecastScreen extends ConsumerWidget {
  const ForecastScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final parameters = ref.watch(parameterProvider);
    final currentIndex = ref.watch(parameterIndexProvider);
    final isLast = currentIndex == parameters.length - 1;
    final isFirst = currentIndex == 0;
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 10, 5),
              child: Text(
                'New',
                textAlign: TextAlign.left,
                style: AppTextStyles.heading6,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 0, 10, 10),
              child: Text(
                'Forecast',
                textAlign: TextAlign.left,
                style: AppTextStyles.heading7,
              ),
            ),

            // paramater
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
                  Text(
                    parameters[currentIndex].name,
                    style: AppTextStyles.normal6,
                  ),
                  Spacer(),
                  Row(
                    children: [
                      Text(
                        '${currentIndex + 1}',
                        style: AppTextStyles.heading5,
                      ),
                      Text(
                        '/${parameters.length}',
                        style: AppTextStyles.normal6,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 40, 20, 20),
              child: Center(
                child: ArcWithCenteredCount(
                  unit: parameters[currentIndex].unit,
                ),
              ),
            ),
            Center(child: CustomSlider()),

            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20.0,
                  vertical: 10,
                ),
                child: Text('Slide up to desired input value'),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                children: [
                  SmallButton(
                    content: (isFirst) ? 'Cancel' : Icons.chevron_left,
                    onPressed: () {
                      if (isFirst) {
                        // Navigator.of(context).pop();
                      } else {
                        ref.read(parameterIndexProvider.notifier).state--;
                        ref.read(sliderProvider.notifier).state = 0;
                      }
                    },
                  ),
                  Spacer(),
                  SmallButton(
                    content: (isLast) ? 'Forecast' : Icons.chevron_right,
                    onPressed: () {
                      if (isLast) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Forecasting...")),
                        );
                      } else {
                        ref.read(parameterIndexProvider.notifier).state++;
                        ref.read(sliderProvider.notifier).state = 0;
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
