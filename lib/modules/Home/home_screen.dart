import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:solarcast_frontend/Themes/text_style.dart';
import 'package:solarcast_frontend/common/count_with_unit.dart';
import 'package:solarcast_frontend/common/custom_card.dart';
import 'package:solarcast_frontend/common/notification_card.dart';
import 'package:solarcast_frontend/common/power_graph.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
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
                        CountWithUnit(count: 74, unit: 'kW'),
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: Text('Previous 5 Hours', style: AppTextStyles.normal2),
            ),
            // Graph plot
            Center(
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
            // History
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Text('History', style: AppTextStyles.normal2),
            ),
            // History Cards
            Center(
              child: Column(
                children: [
                  NotificationCard(
                    prefixIcon: 'assets/images/solar_small.png',
                    title: '1 Jan, 2024',
                    count: 24,
                    unit: 'kW',
                    onTap: () {
                      context.go('/details');
                    },
                  ),

                  NotificationCard(
                    prefixIcon: 'assets/images/solar_small.png',
                    title: '3 Jan, 2024',
                    count: 34,
                    unit: 'kW',
                    onTap: () {
                      context.go('/details');
                    },
                  ),

                  NotificationCard(
                    prefixIcon: 'assets/images/solar_small.png',
                    title: '20 Feb, 2024',
                    count: 60,
                    unit: 'kW',
                    onTap: () {
                      context.go('/details');
                    },
                  ),
                  NotificationCard(
                    prefixIcon: 'assets/images/solar_small.png',
                    title: '1 March, 2024',
                    count: 44,
                    unit: 'kW',
                    onTap: () {
                      context.go('/details');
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
