import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';
import '../viewmodels/auth_viewmodel.dart';
import '../services/firestore_service.dart';
import '../models/bin_model.dart';

class QrScanView extends StatefulWidget {
  const QrScanView({super.key});

  @override
  State<QrScanView> createState() => _QrScanViewState();
}

class _QrScanViewState extends State<QrScanView> {
  MobileScannerController cameraController = MobileScannerController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Escanear QR Code'),
        actions: [
          IconButton(
            icon: const Icon(Icons.flashlight_on),
            onPressed: () => cameraController.toggleTorch(),
          ),
        ],
      ),
      body: MobileScanner(
        controller: cameraController,
        onDetect: (capture) {
          final List<Barcode> barcodes = capture.barcodes;
          for (final barcode in barcodes) {
            if (barcode.rawValue != null) {
              _processQrCode(barcode.rawValue!);
              break;
            }
          }
        },
      ),
    );
  }

  void _processQrCode(String qrCode) async {
    final authViewModel = Provider.of<AuthViewModel>(context, listen: false);
    final user = authViewModel.user;
    if (user == null) return;

    final firestoreService = FirestoreService();
    final bins = await firestoreService.getBins();
    BinModel? bin;
    try {
      bin = bins.firstWhere((b) => b.id == qrCode);
    } catch (e) {
      bin = null;
    }

    if (bin != null) {
      // Simulate recycling PET bottle, add 10 points
      final newPoints = user.points + 10;
      await firestoreService.updateUserPoints(user.id, newPoints);
      await firestoreService.addHistory(user.id, bin.id, 10);

      // Update local user
      authViewModel.user!.points = newPoints;
      authViewModel.notifyListeners();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Reciclagem registrada! +10 pontos')),
        );
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Lixeira não encontrada')),
        );
      }
    }
  }

  @override
  void dispose() {
    cameraController.dispose();
    super.dispose();
  }
}