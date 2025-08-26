import 'package:flutter/material.dart';
import 'Pages/home.dart';
import 'Pages/startpage.dart';

void main() => runApp(MaterialApp(
  routes: {
    '/': (context) => const StartPage(),
    '/home':(context)=>const Home(),
  },
));
