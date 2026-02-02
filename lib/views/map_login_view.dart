import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/auth_viewmodel.dart';
import 'map_view.dart';

class MapLoginView extends StatelessWidget {
  const MapLoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const MapView(),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/login'),
        child: const Icon(Icons.login),
      ),
    );
  }
}