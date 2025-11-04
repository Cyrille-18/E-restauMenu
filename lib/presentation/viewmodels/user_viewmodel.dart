import 'package:flutter/foundation.dart';
import '../../domain/usecases/get_users_usecase.dart';
import '../../domain/usecases/get_user_by_id_usecase.dart';
import '../../domain/entities/user_entity.dart';

class UserViewModel with ChangeNotifier {
  final GetUsersUseCase getUsersUseCase;
  final GetUserByIdUseCase getUserByIdUseCase;

  UserViewModel({
    required this.getUsersUseCase,
    required this.getUserByIdUseCase,
  });

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  List<UserEntity> _users = [];
  List<UserEntity> get users => _users;

  UserEntity? _selectedUser;
  UserEntity? get selectedUser => _selectedUser;

  Future<void> loadUsers() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _users = await getUsersUseCase();
      _error = null;
    } catch (e) {
      _error = 'Failed to load users: $e';
      _users = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadUserById(String userId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _selectedUser = await getUserByIdUseCase(userId);
      _error = null;
    } catch (e) {
      _error = 'Failed to load user: $e';
      _selectedUser = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void selectUser(String userId) {
    _selectedUser = _users.firstWhere(
      (user) => user.id == userId,
      orElse: () => _users.first,
    );
    notifyListeners();
  }
}
