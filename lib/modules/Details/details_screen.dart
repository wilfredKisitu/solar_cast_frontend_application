import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:solarcast_frontend/Themes/colors.dart';
import 'package:solarcast_frontend/Themes/text_style.dart';
import 'package:solarcast_frontend/common/count_with_unit.dart';
import 'package:solarcast_frontend/common/custom_card.dart';
import 'package:solarcast_frontend/common/power_graph.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primaryWhite,
      appBar: AppBar(
        title: Image.asset('assets/images/logo_small.png'),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            context.go('/main');
          },
          icon: Icon(Icons.chevron_left, size: 40),
        ),
        backgroundColor: AppColor.primaryWhite,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: SizedBox(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CountWithUnit(count: 24, unit: 'kW'),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(0, 5, 0, 0),
                          child: Text('12 Feb, 2024'),
                        ),
                      ],
                    ),
                  ),
                ),
                Spacer(),
                // image
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 20,
                  ),
                  child: Image.asset('assets/images/solar.png'),
                ),
              ],
            ),

            // Analytics
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Text('Analytics', style: AppTextStyles.normal2),
            ),
            // cards
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: InfoCard(
                          imagePath: 'assets/images/wind.png',
                          title: 'Wind Speed',
                          count: 24,
                          unit: 'mph',
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: InfoCard(
                          imagePath: 'assets/images/temperature.png',
                          title: 'Temperature',
                          count: 30,
                          unit: '\u00B0C',
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: InfoCard(
                          imagePath: 'assets/images/solarR.png',
                          title: 'Solar Radiation',
                          count: 80,
                          unit: 'Wph',
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.0),
                        child: InfoCard(
                          imagePath: 'assets/images/humidity.png',
                          title: 'Humidity',
                          count: 35,
                          unit: '%',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: Text('Previous 5 Hours', style: AppTextStyles.normal2),
            ),
            // Graph plot
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: const [
                    ForecastBar(hour: 17, forecastPower: 1200),
                    ForecastBar(hour: 18, forecastPower: 2500),
                    ForecastBar(hour: 20, forecastPower: 4800),
                    ForecastBar(hour: 21, forecastPower: 3000),
                    ForecastBar(hour: 22, forecastPower: 3000),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
