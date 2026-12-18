import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';

void main() { runApp(const SKRidesApp()); }

class SKRidesApp extends StatelessWidget {
  const SKRidesApp({super.key});
  @override
