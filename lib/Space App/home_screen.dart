import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:space/Space%20App/app_color.dart';
import 'package:space/Space%20App/bottom_button.dart';
import 'package:space/Space%20App/details_planets.dart';
import 'model/planet_model.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = 'home_screen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _controller = PageController();

  int currentIndex = 0 ;

  List<PlanetModel> planets = [
    PlanetModel(
      name: 'Mercury',
      image: 'assets/images/mercury.png',
      title: 'Mercury: The Closest Planet',
      about: 'The Sun is the heart of our solar system, a massive ball of plasma that provides heat, light, and energy to everything within its gravitational pull. Its immense size and temperature are fueled by nuclear fusion, a process that combines hydrogen atoms into helium, releasing vast amounts of energy. The Sun\'s magnetic field, which is constantly changing, influences solar activity like sunspots and solar flares, affecting space weather and potentially disrupting Earth-based technologies.',
      distanceFromSun: '57,909,227',
      lengthOfDay: '1407.6',
      orbitalPeriod: '0.24',
      radius: '2439.7',
      mass: '3.301 × 10²³',
      gravity: '3.7',
      surfaceArea: '7.48 × 10⁷',
    ),
    PlanetModel(
      name: 'Venus',
      image: 'assets/images/venus.png',
      title: 'Venus: Earth\'s Toxic Twin',
      about: 'Venus is often referred to as Earth\'s twin due to its similar size and composition. However, its thick atmosphere, composed primarily of carbon dioxide, traps heat, making it the hottest planet in our solar system. This greenhouse effect has created a hostile environment with temperatures hot enough to melt lead. Venus is also shrouded in a thick layer of sulfuric acid clouds, which reflect sunlight and give it a yellowish appearance.',
      distanceFromSun: '108,209,072',
      lengthOfDay: '5832.2',
      orbitalPeriod: '0.62',
      radius: '6,051.8',
      mass: '4.867 × 10²⁴',
      gravity: '8.87',
      surfaceArea: '4.60 × 10⁸',
    ),
    PlanetModel(
      name: 'Earth',
      image: 'assets/images/earth.png',
      title: 'Earth: Our Blue Marble',
      about: 'Earth is the only known planet in the universe that supports life. Its unique combination of factors, including liquid water, a breathable atmosphere, and a suitable distance from the Sun, has created the ideal conditions for the development of complex organisms. Earth\'s magnetic field protects it from harmful solar radiation, and its atmosphere helps to regulate temperature and weather patterns.',
      distanceFromSun: '149,598,026',
      lengthOfDay: '23.93',
      orbitalPeriod: '1',
      radius: '6,371',
      mass: '5.972 × 10²⁴',
      gravity: '9.81',
      surfaceArea: '5.10 × 10⁸',
    ),
    PlanetModel(
      name: 'Mars',
      image: 'assets/images/mars.png',
      title: 'Mars: The Red Planet',
      about: 'Mars, often called the Red Planet due to its reddish hue caused by iron oxide, is a cold, rocky world with a thin atmosphere. It has polar ice caps, ancient riverbeds, and evidence of past volcanic activity, suggesting that it once had a warmer, wetter climate. Mars is a prime target for exploration due to its potential for past or present life, and NASA\'s Perseverance rover is currently searching for signs of ancient microbial life on the planet\'s surface.',
      distanceFromSun: '227,943,824',
      lengthOfDay: '24.62',
      orbitalPeriod: '1.88',
      radius: '3,389.5',
      mass: '6.39 × 10²³',
      gravity: '3.71',
      surfaceArea: '1.45 × 10⁸',
    ),
    PlanetModel(
      name: 'Jupiter',
      image: 'assets/images/jupiter.png',
      title: 'Jupiter: The Gas Giant',
      about: 'Jupiter is the largest planet in our solar system, a gas giant composed primarily of hydrogen and helium. Its Great Red Spot, a massive storm that has been raging for centuries, is a testament to its turbulent atmosphere. Jupiter has a strong magnetic field and numerous moons, including Europa, which is believed to have a subsurface ocean that could potentially harbor life.',
      distanceFromSun: '778,340,821',
      lengthOfDay: '9.92',
      orbitalPeriod: '11.86',
      radius: '69,911',
      mass: '1.898 × 10²⁷',
      gravity: '24.79',
      surfaceArea: '6.21 × 10¹⁰',
    ),
    PlanetModel(
      name: 'Saturn',
      image: 'assets/images/saturn.png',
      title: 'Saturn: The Ringed Planet',
      about: 'Saturn is best known for its spectacular rings, which are composed of countless ice particles and rocks. It is a gas giant with a composition similar to Jupiter, but its rings and moons give it a distinct appearance. Saturn\'s largest moon, Titan, has a thick atmosphere and is the only known celestial body outside of Earth with liquid lakes and rivers.',
      distanceFromSun: '1,426,666,422',
      lengthOfDay: '10.66',
      orbitalPeriod: '29.46',
      radius: '58,232',
      mass: '5.683 × 10²⁶',
      gravity: '10.44',
      surfaceArea: '4.27 × 10¹⁵',
    ),
    PlanetModel(
      name: 'Uranus',
      image: 'assets/images/uranus.png',
      title: 'Uranus: The Tilted Planet',
      about: 'Uranus is an ice giant with a unique axial tilt, causing its seasons to be extreme. It is surrounded by faint rings and has numerous moons, including Miranda, known for its chaotic terrain. Uranus\'s atmosphere is composed primarily of hydrogen, helium, and methane, giving it a pale blue color.',
      distanceFromSun: '2,870,990,000',
      lengthOfDay: '17.24',
      orbitalPeriod: '84.01',
      radius: '25,362',
      mass: '8.681 × 10²⁵',
      gravity: '8.69',
      surfaceArea: '8.1 × 10¹⁵',
    ),
    PlanetModel(
      name: 'Neptune',
      image: 'assets/images/neptune.png',
      title: 'Neptune: The Distant World',
      about: 'Neptune is the farthest planet from the Sun and is another ice giant. Its atmosphere is similar to Uranus, but it is a deeper blue color due to the presence of methane. Neptune has several moons, including Triton, which orbits the planet in a retrograde direction and is believed to be a captured Kuiper Belt object.',
      distanceFromSun: '4,498,252,900',
      lengthOfDay: '16.11',
      orbitalPeriod: '164.8',
      radius: '24,622',
      mass: '1.024 × 10²⁶',
      gravity: '11.15',
      surfaceArea: '7.65 × 10¹⁵',
    ),
  ];

  @override
  Widget build(BuildContext context) {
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    'Explore',
                    style: TextStyle(
                      color: AppColor.whiteColor,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: 100,),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0,vertical: 10),
                  child: Text('Which planet',
                  style: TextStyle(
                    color: AppColor.whiteColor,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text('would you like to explore?',
                    style: TextStyle(
                      color: AppColor.whiteColor,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _controller,
                    itemCount: planets.length,
                    onPageChanged: (newIndex) {
                      setState(() {
                        currentIndex = newIndex;
                      });
                    },
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Image.asset(
                          planets[index].image,
                          fit: BoxFit.contain,
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFEE403D),
                          shape: const CircleBorder(),
                          padding: const EdgeInsets.all(14),
                        ),
                        onPressed: () {
                          if (currentIndex > 0) {
                            _controller.animateToPage(
                              currentIndex - 1,
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          }
                        },
                        child: const Icon(Icons.arrow_back, color: Colors.white),
                      ),


                      Text(
                        planets[currentIndex].name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),


                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFEE403D),
                          shape: const CircleBorder(),
                          padding: const EdgeInsets.all(14),
                        ),
                        onPressed: () {
                          if (currentIndex < planets.length - 1) {
                          _controller.animateToPage(
                              currentIndex + 1,
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          }
                        },
                        child: const Icon(Icons.arrow_forward, color: Colors.white),
                      ),
                    ],
                  ),
                ),

                BottomButton(routeTo: DetailsPlanets.routeName,
                  textButton: planets[currentIndex].name,
                arguments: planets[currentIndex])
              ],
            ),
          ),
        ],
      ),
    );
  }
}


// children: [
//   Padding(
//     padding: const EdgeInsets.all(20.0),
//     child: Image.asset('assets/images/mercury.png'),
//   ),
//   Padding(
//     padding: const EdgeInsets.all(20.0),
//     child: Image.asset('assets/images/venus.png'),
//   ),
//   Padding(
//     padding: const EdgeInsets.all(20.0),
//     child: Image.asset('assets/images/earth.png'),
//   ),
//   Padding(
//     padding: const EdgeInsets.all(20.0),
//     child: Image.asset('assets/images/mars.png'),
//   ),
//   Padding(
//     padding: const EdgeInsets.all(20.0),
//     child: Image.asset('assets/images/jupiter.png'),
//   ),
//   Padding(
//     padding: const EdgeInsets.all(20.0),
//     child: Image.asset('assets/images/saturn.png'),
//   ),
//   Padding(
//     padding: const EdgeInsets.all(20.0),
//     child: Image.asset('assets/images/uranus.png'),
//   ),
//   Padding(
//     padding: const EdgeInsets.all(20.0),
//     child: Image.asset('assets/images/neptune.png'),
//   ),
// ],

