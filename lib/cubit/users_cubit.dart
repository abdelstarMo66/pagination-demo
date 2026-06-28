import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/user_model.dart';
import '../repositories/user_repository.dart';
import '../states/users_state.dart';

class UsersCubit extends Cubit<UsersStates> {
  final UserRepository _repository;
  List<UserModel> _users = [];

  UsersCubit({required UserRepository repository})
    : _repository = repository,
      super(UsersInitial());

  Future<void> fetchUsers({required int page}) async {
    try {
      if (page == 1) {
        emit(UsersLoading());
      } else {
        emit(UsersLoadingMore(users: _users));
      }

      final newUsers = await _repository.getUsers(page: page);
      final hasReachedMax = newUsers.length < UserRepository.pageSize;

      _users = [..._users, ...newUsers];

      emit(
        UsersSuccess(
          users: _users,
          newUsers: newUsers,
          hasReachedMax: hasReachedMax,
        ),
      );
    } catch (e) {
      emit(UsersFailure(errorMessage: e.toString()));
    }
  }

  Future<void> refresh() async {
    _users = [];
    emit(UsersInitial());
  }
}
