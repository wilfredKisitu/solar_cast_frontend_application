import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:solarcast_frontend/services/add_user_service.dart';

final addUserProvider = Provider<AddUserService>((ref) => AddUserService());

class CreateUserNotifier extends StateNotifier<AsyncValue<String?>> {
  CreateUserNotifier(this._addUserService) : super(const AsyncValue.data(null));

  final AddUserService _addUserService;

  Future<void> createUser(String name, String email, String password) async {
    state = const AsyncValue.loading();
    try {
      final message = await _addUserService.createUser(name, email, password);
      state = AsyncValue.data(message);
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }
}

final createUserProvider =
    StateNotifierProvider<CreateUserNotifier, AsyncValue<String?>>(
      (ref) => CreateUserNotifier(ref.watch(addUserProvider)),
    );
