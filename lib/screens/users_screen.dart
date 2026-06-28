import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../cubit/users_cubit.dart';
import '../models/user_model.dart';
import '../repositories/user_repository.dart';
import '../states/users_state.dart';
import 'widgets/user_card.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  final PagingController<int, UserModel> _pagingController = PagingController(
    firstPageKey: 1,
  );

  @override
  void initState() {
    super.initState();

    _pagingController.addPageRequestListener((pageKey) {
      context.read<UsersCubit>().fetchUsers(page: pageKey);
    });
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('المستخدمين'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: BlocListener<UsersCubit, UsersStates>(
        listener: (context, state) {
          if (state is UsersSuccess) {
            if (state.hasReachedMax) {
              _pagingController.appendLastPage(state.newUsers);
            } else {
              final nextPageKey =
                  (state.users.length ~/ UserRepository.pageSize) + 1;
              _pagingController.appendPage(state.newUsers, nextPageKey);
            }
          } else if (state is UsersFailure) {
            _pagingController.error = state.errorMessage;
          }
        },
        child: RefreshIndicator(
          onRefresh: () async {
            _pagingController.refresh();
            context.read<UsersCubit>().refresh();
          },
          child: PagedListView<int, UserModel>(
            pagingController: _pagingController,
            padding: const EdgeInsets.symmetric(vertical: 12),
            builderDelegate: PagedChildBuilderDelegate<UserModel>(
              itemBuilder: (context, user, index) => UserCard(user: user),

              firstPageProgressIndicatorBuilder: (_) => const Center(
                child: Padding(
                  padding: EdgeInsets.all(32),
                  child: CircularProgressIndicator(),
                ),
              ),

              newPageProgressIndicatorBuilder: (_) => const Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: CircularProgressIndicator()),
              ),

              firstPageErrorIndicatorBuilder: (_) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.wifi_off, size: 64, color: Colors.grey),
                    const SizedBox(height: 12),
                    const Text(
                      'حصل خطأ في التحميل',
                      style: TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: () {
                        _pagingController.refresh();
                        context.read<UsersCubit>().refresh();
                      },
                      child: const Text('حاول تاني'),
                    ),
                  ],
                ),
              ),

              newPageErrorIndicatorBuilder: (_) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextButton.icon(
                    onPressed: () => _pagingController.retryLastFailedRequest(),
                    icon: const Icon(Icons.refresh),
                    label: const Text('إعادة المحاولة'),
                  ),
                ),
              ),

              noMoreItemsIndicatorBuilder: (_) => const Padding(
                padding: EdgeInsets.all(16),
                child: Center(
                  child: Text(
                    'تم تحميل كل المستخدمين',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ),

              noItemsFoundIndicatorBuilder: (_) =>
                  const Center(child: Text('لا يوجد مستخدمين')),
            ),
          ),
        ),
      ),
    );
  }
}
