import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../services/api_service.dart';

class UserProvider extends ChangeNotifier {
  final ApiService _apiService;

  UserProvider({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  List<User> _users = [];
  bool _isLoading = false;
  bool _isDataLoaded = false;
  String? _errorMessage;

  List<User> get users => _users;
  bool get isLoading => _isLoading;
  bool get isDataLoaded => _isDataLoaded;
  String? get errorMessage => _errorMessage;
  bool get hasError => _errorMessage != null;
  bool get isEmpty => _users.isEmpty && !_isLoading && !hasError;

  Future<void> fetchUsers({bool forceRefresh = false}) async {
    if (_isDataLoaded && !forceRefresh) {
      return;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _users = await _apiService.getUsers();
      _isDataLoaded = true;
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
      if (!forceRefresh) {
        _users = [];
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refresh() async {
    await fetchUsers(forceRefresh: true);
  }

  @override
  void dispose() {
    _apiService.dispose();
    super.dispose();
  }
}