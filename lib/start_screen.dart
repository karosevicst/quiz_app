import 'package:flutter/material.dart';

final alignment1 = Alignment.topCenter;
final alignment2 = Alignment.bottomCenter;

class StartScreen extends StatelessWidget {
  const StartScreen(this.switchScreen, {super.key});

  final void Function() switchScreen;

  // const StartScreen.purple({super.key})
  //   : color1 = const Color.fromARGB(255, 89, 21, 167),
  //     color2 = const Color.fromARGB(255, 28, 14, 44);

  // final Color color1;
  // final Color color2;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            'assets/images/quiz-logo.png',
            width: 300,
            height: 300,
            fit: BoxFit.cover,
            color: const Color.fromARGB(120, 255, 255, 255),
          ),
          const SizedBox(height: 30),
          const Text(
            'Learn Flutter the fun way!',
            style: TextStyle(color: Colors.white, fontSize: 15),
          ),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: switchScreen,
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              textStyle: const TextStyle(fontSize: 15),
            ),
            icon: const Icon(Icons.arrow_right_alt_rounded),
            label: const Text('Start Quiz'),
          ),
        ],
      ),
    );
  }
}


      // child: Center(
      //   child:  Image.asset('assets/images/quiz-logo.png', width: 300, height: 300, fit: BoxFit.cover),
        // child: const Text(
          // 'Quizzler',