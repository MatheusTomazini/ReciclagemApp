import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/auth_viewmodel.dart';
import '../services/firestore_service.dart';

class RewardsView extends StatefulWidget {
  const RewardsView({super.key});

  @override
  State<RewardsView> createState() => _RewardsViewState();
}

class _RewardsViewState extends State<RewardsView> {
  List<Map<String, dynamic>> _rewards = [];

  @override
  void initState() {
    super.initState();
    _loadRewards();
  }

  Future<void> _loadRewards() async {
    final firestoreService = FirestoreService();
    _rewards = await firestoreService.getRewards();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final authViewModel = Provider.of<AuthViewModel>(context);
    final user = authViewModel.user;

    return Scaffold(
      appBar: AppBar(title: const Text('Recompensas')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Seus Pontos: ${user?.points ?? 0}',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: _rewards.length,
                itemBuilder: (context, index) {
                  final reward = _rewards[index];
                  return Card(
                    child: ListTile(
                      title: Text(reward['title']),
                      subtitle: Text('${reward['cost']} pontos'),
                      trailing: ElevatedButton(
                        onPressed: (user?.points ?? 0) >= reward['cost']
                            ? () => _redeemReward(reward)
                            : null,
                        child: const Text('Trocar'),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _redeemReward(Map<String, dynamic> reward) async {
    final authViewModel = Provider.of<AuthViewModel>(context, listen: false);
    final user = authViewModel.user;
    if (user == null) return;

    final newPoints = user.points - (reward['cost'] as int);
    final firestoreService = FirestoreService();
    await firestoreService.updateUserPoints(user.id, newPoints);
    user.points = newPoints;
    authViewModel.notifyListeners();

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Recompensa "${reward['title']}" resgatada!')),
      );
      setState(() {});
    }
  }
}