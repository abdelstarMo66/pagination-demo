import '../models/user_model.dart';

abstract class UsersStates {}

class UsersInitial extends UsersStates {}

class UsersLoading extends UsersStates {}

class UsersLoadingMore extends UsersStates {
  final List<UserModel> users;

  UsersLoadingMore({required this.users});
}

class UsersSuccess extends UsersStates {
  final List<UserModel> users;
  final List<UserModel> newUsers;
  final bool hasReachedMax;

  UsersSuccess({
    required this.users,
    required this.newUsers,
    required this.hasReachedMax,
  });
}

class UsersFailure extends UsersStates {
  final String errorMessage;

  UsersFailure({required this.errorMessage});
}
