import '../repositories/auth_repository.dart';
import '../entities/user_entity.dart';

class GetAllUsersUseCase {
  final AuthRepository repository;

  GetAllUsersUseCase(this.repository);

  Future<List<UserEntity>> call() {
    return repository.getAllUsers();
  }
}
