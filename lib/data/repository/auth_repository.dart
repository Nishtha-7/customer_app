import '../models/user_model.dart';

class AuthRepository {
  UserModel? _current;

  Future<UserModel> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 600));
    _current = UserModel(id: 'u1', name: 'Foodie', email: email);
    return _current!;
  }

  Future<UserModel> signup(String name, String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 600));
    _current = UserModel(id: 'u1', name: name, email: email);
    return _current!;
  }

  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _current = null;
  }

  UserModel? get current => _current;
}
