import '../models/bin_model.dart';
import '../models/user_model.dart';

class FirestoreService {
  // Mock bins
  Future<List<BinModel>> getBins() async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      BinModel(id: 'bin1', name: 'Lixeira Central Cotia', lat: -23.6036, lng: -46.9190, status: 'ativo'),
      BinModel(id: 'bin2', name: 'Lixeira Parque', lat: -23.6100, lng: -46.9200, status: 'ativo'),
      BinModel(id: 'bin3', name: 'Lixeira Shopping', lat: -23.6000, lng: -46.9150, status: 'inativo'),
    ];
  }

  // Mock user data
  Future<UserModel?> getUserData(String userId) async {
    return UserModel(id: userId, email: 'teste@ecocotia.com', name: 'Usuário Teste', points: 50);
  }

  // Mock update points
  Future<void> updateUserPoints(String userId, int points) async {
    // Do nothing
  }

  // Mock add history
  Future<void> addHistory(String userId, String binId, int points) async {
    // Do nothing
  }

  // Mock rewards
  Future<List<Map<String, dynamic>>> getRewards() async {
    return [
      {'id': 'reward1', 'title': 'Cupom 10% desconto', 'cost': 100},
      {'id': 'reward2', 'title': 'Cupom 20% desconto', 'cost': 200},
    ];
  }
}