import 'package:flutter/material.dart';
import 'package:space/Space%20App/app_color.dart';
import 'package:space/Space%20App/data_of_planet.dart';

import 'model/planet_model.dart';

class DetailsPlanets extends StatelessWidget {
  static const String routeName = 'details_planets';

  const DetailsPlanets({super.key});

  @override
  Widget build(BuildContext context) {
    final planet = ModalRoute.of(context)!.settings.arguments as PlanetModel;

    return Scaffold(
      backgroundColor: AppColor.blackColor,
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: 260,
            foregroundDecoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  AppColor.blackColor.withOpacity(0.5),
                  AppColor.blackColor,
                ],
              ),
            ),
            child: Image.asset(
              'assets/images/half_plan.png',
              width: double.infinity,
              height: 260,
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColor.redColor,
                            shape: CircleBorder(),
                            padding: EdgeInsets.all(16),
                          ),
                          child: Icon(
                            Icons.arrow_back,
                            color: AppColor.whiteColor,
                          ),
                        ),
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
                      SizedBox(width: 100),
                    ],
                  ),
                  SizedBox(height: 90),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        planet.title,
                        style: TextStyle(
                          color: AppColor.whiteColor,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Image.asset(
                      planet.image,
                      height: 280,
                      fit: BoxFit.contain,
                    ),
                  ),

                  Column(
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
                      DataOfPlanet(
                        label: 'Distance from Sun (km)',
                        value: planet.distanceFromSun,
                      ),
                      DataOfPlanet(
                        label: 'Length of Day (hours)',
                        value: planet.lengthOfDay,
                      ),
                      DataOfPlanet(
                        label: 'Orbital Period (Earth years)',
                        value: planet.orbitalPeriod,
                      ),
                      DataOfPlanet(label: 'Radius (km)', value: planet.radius),
                      DataOfPlanet(label: 'Mass (kg)', value: planet.mass),
                      DataOfPlanet(
                        label: 'Gravity (m/s²)',
                        value: planet.gravity,
                      ),
                      DataOfPlanet(
                        label: 'Surface Area (km²)',
                        value: planet.surfaceArea,
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'app_color.dart';
// import 'model/planet_model.dart';
//
// class DetailsPlanets extends StatelessWidget {
//   static const String routeName = 'details_planets';
//   const DetailsPlanets({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final planet = ModalRoute.of(context)!.settings.arguments as PlanetModel;
//
//     return Scaffold(
//       backgroundColor: AppColor.blackColor,
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Stack(
//               children: [
//                 Image.asset(
//                   'assets/images/half_plan.png',
//                   width: double.infinity,
//                   height: 220,
//                   fit: BoxFit.cover,
//                 ),
//                 Container(
//                   width: double.infinity,
//                   height: 220,
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       begin: Alignment.topCenter,
//                       end: Alignment.bottomCenter,
//                       colors: [
//                         Colors.transparent,
//                         AppColor.blackColor.withOpacity(0.8),
//                         AppColor.blackColor,
//                       ],
//                     ),
//                   ),
//                 ),
//                 SafeArea(
//                   child: Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                     child: Row(
//                       children: [
//                         ElevatedButton(
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: AppColor.redColor,
//                             shape: const CircleBorder(),
//                             padding: const EdgeInsets.all(12),
//                           ),
//                           onPressed: () {
//                             Navigator.pop(context);
//                           },
//                           child: Icon(Icons.arrow_back, color: AppColor.whiteColor),
//                         ),
//                         Expanded(
//                           child: Text(
//                             planet.name,
//                             textAlign: TextAlign.center,
//                             style: TextStyle(
//                               color: AppColor.whiteColor,
//                               fontSize: 24,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 48),
//                       ],
//                     ),
//                   ),
//                 ),
//                 Positioned(
//                   bottom: 10,
//                   left: 16,
//                   child: Text(
//                     planet.title,
//                     style: TextStyle(
//                       color: AppColor.whiteColor,
//                       fontSize: 22,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//
//             Padding(
//               padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 30),
//               child: Center(
//                 child: Image.asset(
//                   planet.image,
//                   height: 280,
//                   fit: BoxFit.contain,
//                 ),
//               ),
//             ),
//
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'About',
//                     style: TextStyle(
//                       color: AppColor.whiteColor,
//                       fontSize: 24,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Text(
//                     planet.about,
//                     style: TextStyle(
//                       color: AppColor.whiteColor,
//                       fontSize: 16,
//                       height: 1.5,
//                     ),
//                   ),
//                   const SizedBox(height: 20),
//                   buildInfoRow('Distance from Sun (km)', planet.distanceFromSun),
//                   buildInfoRow('Length of Day (hours)', planet.lengthOfDay),
//                   buildInfoRow('Orbital Period (Earth years)', planet.orbitalPeriod),
//                   buildInfoRow('Radius (km)', planet.radius),
//                   buildInfoRow('Mass (kg)', planet.mass),
//                   buildInfoRow('Gravity (m/s²)', planet.gravity),
//                   buildInfoRow('Surface Area (km²)', planet.surfaceArea),
//                   const SizedBox(height: 30),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget buildInfoRow(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: Text(
//         '$label : $value',
//         style: TextStyle(
//           color: AppColor.whiteColor,
//           fontSize: 16,
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//     );
//   }
// }
