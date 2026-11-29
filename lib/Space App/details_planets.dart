import 'package:flutter/material.dart';
import 'app_color.dart';
import 'model/planet_model.dart';
// استدعي هنا ملف الـ PlanetModel بتاعك

class DetailsPlanets extends StatelessWidget {
  static const String routeName = 'details_planets';
  const DetailsPlanets({super.key});

  @override
  Widget build(BuildContext context) {
    // 1. استلام "شنطة البيانات" اللي اتبعتت من HomeScreen
    final planet = ModalRoute.of(context)!.settings.arguments as PlanetModel;

    return Scaffold(
      backgroundColor: AppColor.blackColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.asset(
                  'assets/images/half_plan.png',
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.cover,
                ),
                Container(
                  width: double.infinity,
                  height: 220,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        AppColor.blackColor.withOpacity(0.8),
                        AppColor.blackColor,
                      ],
                    ),
                  ),
                ),
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Row(
                      children: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColor.redColor,
                            shape: const CircleBorder(),
                            padding: const EdgeInsets.all(12),
                          ),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Icon(Icons.arrow_back, color: AppColor.whiteColor),
                        ),
                        Expanded(
                          child: Text(
                            planet.name,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColor.whiteColor,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 48),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 10,
                  left: 16,
                  child: Text(
                    planet.title,
                    style: TextStyle(
                      color: AppColor.whiteColor,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
              child: Center(
                child: Image.asset(
                  planet.image,
                  height: 280,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'About',
                    style: TextStyle(
                      color: AppColor.whiteColor,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    planet.about,
                    style: TextStyle(
                      color: AppColor.whiteColor,
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 20),
                  buildInfoRow('Distance from Sun (km)', planet.distanceFromSun),
                  buildInfoRow('Length of Day (hours)', planet.lengthOfDay),
                  buildInfoRow('Orbital Period (Earth years)', planet.orbitalPeriod),
                  buildInfoRow('Radius (km)', planet.radius),
                  buildInfoRow('Mass (kg)', planet.mass),
                  buildInfoRow('Gravity (m/s²)', planet.gravity),
                  buildInfoRow('Surface Area (km²)', planet.surfaceArea),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        '$label : $value',
        style: TextStyle(
          color: AppColor.whiteColor,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}