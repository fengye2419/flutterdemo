import '../models/user.dart';
import '../utils/constants.dart';
import 'storage_service.dart';

class AuthService {
  final StorageService _storage = StorageService();

  // 注册用户
  Future<User?> register(String username, String email, String password) async {
    // 模拟注册逻辑（实际应用中应该验证密码等）
    final userId = 'user_${DateTime.now().millisecondsSinceEpoch}';
    final user = User(
      id: userId,
      username: username,
      email: email,
      createdAt: DateTime.now(),
      preferences: {},
    );

    await _storage.saveUser(user);
    await _storage.setString(AppConstants.keyUserId, userId);
    await _storage.setBool(AppConstants.keyIsLoggedIn, true);

    return user;
  }

  // 登录（模拟）
  Future<User?> login(String email, String password) async {
    // 模拟登录逻辑
    // 在实际应用中，这里应该验证用户凭据
    // 为了演示，我们创建一个默认用户或从存储中获取
    final userId = _storage.getString(AppConstants.keyUserId);
    
    if (userId != null) {
      final user = _storage.getUser(userId);
      if (user != null) {
        await _storage.setBool(AppConstants.keyIsLoggedIn, true);
        return user;
      }
    }

    // 如果没有用户，创建一个默认用户
    final defaultUser = User(
      id: 'user_default',
      username: '学生',
      email: email,
      createdAt: DateTime.now(),
      preferences: {},
    );

    await _storage.saveUser(defaultUser);
    await _storage.setString(AppConstants.keyUserId, defaultUser.id);
    await _storage.setBool(AppConstants.keyIsLoggedIn, true);

    return defaultUser;
  }

  // 登出
  Future<void> logout() async {
    await _storage.setBool(AppConstants.keyIsLoggedIn, false);
  }

  // 获取当前用户
  User? getCurrentUser() {
    final userId = _storage.getString(AppConstants.keyUserId);
    if (userId == null) return null;
    return _storage.getUser(userId);
  }

  // 检查是否已登录
  bool isLoggedIn() {
    return _storage.getBool(AppConstants.keyIsLoggedIn) ?? false;
  }

  // 更新用户信息
  Future<bool> updateUser(User user) async {
    await _storage.saveUser(user);
    return true;
  }
}
