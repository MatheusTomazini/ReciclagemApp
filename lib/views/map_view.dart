import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../models/bin_model.dart';
import '../viewmodels/auth_viewmodel.dart';

class MapView extends StatefulWidget {
  const MapView({super.key});

  @override
  State<MapView> createState() => _MapViewState();
}

class _MapViewState extends State<MapView> {
  List<BinModel> _bins = [];

  @override
  void initState() {
    super.initState();
    _loadBins();
  }

  Future<void> _loadBins() async {
    final firestoreService = FirestoreService();
    _bins = await firestoreService.getBins();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final authViewModel = Provider.of<AuthViewModel>(context);
    final isLoggedIn = authViewModel.user != null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('EcoCotia - Mapa'),
        actions: [
          if (!isLoggedIn)
            TextButton(
              onPressed: () => Navigator.pushNamed(context, '/login'),
              child: const Text('Login', style: TextStyle(color: Colors.white)),
            )
          else
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () async {
                await authViewModel.signOut();
                setState(() {});
              },
            ),
        ],
      ),
      body: Container(
        color: Colors.lightGreen[100],
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.map, size: 100, color: Colors.green),
              const SizedBox(height: 20),
              const Text('Mapa de Lixeiras', style: TextStyle(fontSize: 24)),
              const SizedBox(height: 20),
              Text('Lixeiras carregadas: ${_bins.length}'),
              const SizedBox(height: 20),
              if (isLoggedIn)
                ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/home'),
                  child: const Text('Ir para Home'),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _onBinTap(BinModel bin) {
    Navigator.pushNamed(context, '/qr', arguments: bin.id);
  }
}