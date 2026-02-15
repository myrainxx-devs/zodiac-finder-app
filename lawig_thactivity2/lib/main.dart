import 'package:flutter/material.dart';
import 'package:lawig_thactivity2/pages/zodiacfinder_screen.dart';

//Entry Point

void main() {
    runApp(const ZodiacFinderApp());
}

//Root Widget 

class ZodiacFinderApp extends StatelessWidget {
    const ZodiacFinderApp({super.key});

    @override
    Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Zodiac Finder Application',
        theme: ThemeData(
          colorSchemeSeed: Colors.blue,
          useMaterial3: true),
        home: const ZodiacFinderPage(),
    );
    }
}