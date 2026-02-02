import '../models/user_model.dart';

class AuthService {
  UserModel? _currentUser;

  Stream<UserModel?> get authStateChanges => Stream.value(_currentUser);

  Future<UserModel?> signUp(String email, String password, String name) async {
    // Mock sign up
    await Future.delayed(const Duration(seconds: 1));
    _currentUser = UserModel(id: 'mock_id', email: email, name: name, points: 0);
    return _currentUser;
  }

  Future<UserModel?> signIn(String email, String password) async {
    // Mock sign in
    await Future.delayed(const Duration(seconds: 1));
    if (email == 'teste@ecocotia.com' && password == 'teste123') {
      _currentUser = UserModel(id: 'mock_id', email: email, name: 'Usuário Teste', points: 50);
      return _currentUser;
    }
    throw Exception('Credenciais inválidas');
  }

  Future<void> signOut() async {
    _currentUser = null;
  }

  Future<UserModel?> getUserData(String userId) async {
    return _currentUser;
  }
}