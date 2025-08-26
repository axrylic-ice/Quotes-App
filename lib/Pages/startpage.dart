import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'home.dart';

class StartPage extends StatefulWidget {
  const StartPage({super.key});

  @override
  State<StartPage> createState() => _StartPageState();
}

class _StartPageState extends State<StartPage> {
  void delay() {
    Future.delayed(
        const Duration(seconds: 3),
        () => Navigator.of(context).pushReplacement(MaterialPageRoute(
              builder: (_) => const Home(),
            )));
  }

  @override
  Widget build(BuildContext context) {
    delay();
    return const Scaffold(
      backgroundColor: Color.fromRGBO(9, 8, 24, 1),
      body: Center(
        child: SpinKitThreeInOut(
          color: Color.fromRGBO(55, 14, 205, 1),
          size: 50.0,
        ),
      ),
    );
  }
}
